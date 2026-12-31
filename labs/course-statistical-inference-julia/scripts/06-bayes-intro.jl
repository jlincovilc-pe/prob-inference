# # Bayesian inference
#
# ## Time to capture prey

# ### Load packages

using Distributions
using DataFrames
using CairoMakie
using Turing
using FlexiChains
using PosteriorStats
using IntervalSets
import CSV

path_root = isdir(joinpath(@__DIR__, "data")) ? @__DIR__() : dirname(@__DIR__)

# ### Read data
#
# Simulated data corresponding to the time fur seals need to capture their first prey.

data = CSV.read(joinpath(path_root, "data", "simulated", "time-to-capture.csv"), DataFrame)
n = nrow(data)

# Lets visualise this data:
axis_args = (title = "Time-to-capture prey",
    xlabel = "fur seal age (months)", ylabel = "time (sec)")
scatter(data.age, data.time, axis = axis_args)

# ### Bayesian inference with conjugate posterior

a, b = 2, 30 ## hyperparametros
prior = InverseGamma(a, b)
posterior = InverseGamma(n + a, b + sum(data.time))

# Let's visualise the prior and posterior distribution:

axis_args = (xlabel = "θ", title = "Prior and posterior distributions")
lines(0..70, x -> pdf(prior, x), label = "π(θ)", axis = axis_args)
lines!(0..70, x -> pdf(posterior, x), label = "π(θ ∣ y)")
axislegend()
current_figure()

# #### Point estimate

mean(posterior)
#-
var(posterior)

# #### Credible interval

α = 0.05
ci_q = quantile(posterior, [α/2, 1 - α/2])

#-
samples = rand(posterior, 20000)
ci_hdi = hdi(samples, prob = 1-α)
ci_hdi = collect(endpoints(ci_hdi))

#-

lines(0..70, x -> pdf(posterior, x), label = "π(θ ∣ y)", color = :black);
vlines!(ci_q, label = "Quantile CI", color = :red, linestyle = :dash)
vlines!(ci_hdi, label = "HD CI", color = :blue, linestyle = :dash)
axislegend()
current_figure()

# Let's visualise each approach separately to make the underlying idea concrete.

xgrid = range(0, 70, length = 300)
ygrid = pdf.(posterior, xgrid)

# The quantile approach excludes equal probability $\alpha/2$ from each tail.

xleft = range(0, ci_q[1], length = 100)
xright = range(ci_q[2], 70, length = 100)
fig_q = Figure()
ax_q = Axis(fig_q[1, 1], xlabel = "θ", ylabel = "π(θ ∣ y)", title = "Quantile credible interval")
lines!(ax_q, xgrid, ygrid, color = :black)
band!(ax_q, xleft, 0, pdf.(posterior, xleft), color = (:red, 0.3))
band!(ax_q, xright, 0, pdf.(posterior, xright), color = (:red, 0.3))
vlines!(ax_q, ci_q, color = :gray, linestyle = :dash)
text!(ax_q, 8, 0.01, text = "α/2", align = (:center, :center))
arrows2d!(ax_q, [11], [0.008], [4], [-0.004], shaftwidth = 1, color = :black)
text!(ax_q, 53, 0.01, text = "α/2", align = (:center, :center))
arrows2d!(ax_q, [50], [0.008], [-4] , [-0.004], shaftwidth = 1, color = :black)
fig_q

# The highest density region includes every $\theta$ whose density is at least $k$.

k = pdf(posterior, ci_hdi[1])
xmid = range(ci_hdi[1], ci_hdi[2], length = 100)
fig_hdi = Figure()
ax_hdi = Axis(fig_hdi[1, 1], xlabel = "θ", ylabel = "π(θ ∣ y)",
    title = "Highest density credible interval")
lines!(ax_hdi, xgrid, ygrid, color = :black)
band!(ax_hdi, xmid, 0, pdf.(posterior, xmid), color = (:blue, 0.3))
hlines!(ax_hdi, [k], color = :blue, linestyle = :dot)
vlines!(ax_hdi, ci_hdi, color = :gray, linestyle = :dash)
text!(ax_hdi, 0, k, text = "threshold", align = (:left, :bottom), color = :blue)
text!(ax_hdi, 25, 0.04, text = "1-α", align = (:center, :bottom))
fig_hdi

# #### Comparison with a classical MLE estimator

est = Normal(mean(data.time), sqrt(var(data.time) / 10))

#-

lines(0..70, x -> pdf(posterior, x), label = "π(θ ∣ y)",
    axis = (;title = "Comparison with the MLE")
);
vlines!(ci_q, label = "Quantile CI", color = :red, linestyle = :dash)
lines!(0..70, x -> pdf(est, x), label = "MLE", color = :black)
vlines!(ci_hdi, label = "HDP CI", color = :blue, linestyle = :dash)
axislegend()
current_figure()

# #### Excedance probability

lines(0..70, x -> pdf(posterior, x), label = "π(θ ∣ y)",
    axis = (; title = "Excedance probability"));
vlines!([30], linestyle = :dash, label = "Threshold", color = :red)
axislegend()
current_figure()
#-
1 - cdf(posterior, 30)

# #### A function of the parameter

# Distribution of a more complex function $log(\theta)$.

log_samples = log.(rand(posterior, 10000))
hist(log_samples, normalization = :pdf, bins = 30,
    axis = (xlabel = "log(θ)", ylabel = "posterior", title = "π(log(θ) ∣ y)")
)

# mean of a more complex function

mean(log_samples) # adequate
#-
log(mean(posterior)) # wrong
#-
quantile(log_samples, [α/2, 1 - α/2]) # adequate

# #### Predictive distribution

an = n + a
bn = b + sum(data.time)
#-
preds = bn * (rand(100000) .^ (-1/an) .- 1)
hist(preds, normalization = :pdf, bins = 300)
xlims!(low = 0, high = 300)
lines!(0..200, x -> pdf(Exponential(mean(posterior)), x), color = :red)
current_figure()

# ### Using the Turing package

# Define the Bayesian model.

@model function bayes_exponential(y, n)
    ## prior
    θ ~ InverseGamma(2, 30)

    ## likelihood
    for i in 1:n
        y[i] ~ Exponential(θ)
    end
end

# Evaluate the model in the data.

m1 = bayes_exponential(data.time, n)

# Sample from the posterior distribution using MCMC.

chain = Turing.sample(m1, NUTS(0.65), 10000)
summarystats(chain)

# Visualise traceplot and density of the posterior.

postsamples = vec(chain[:θ])
hist(postsamples, bins = 50, normalization = :pdf)

# Visualise prior and posterior densities.

axis_args = (xlabel = "θ", ylabel = "density",
    title = "Comparison of the analytical result and MCMC")
hist(postsamples, label = "Turing.jl", axis = axis_args, bins = 50, normalization = :pdf)
lines!(0..100, x -> pdf(prior, x), label = "π(θ)", color = :red)
lines!(0..100, x -> pdf(posterior, x), label = "π(θ∣y)", color = :blue)
axislegend()
current_figure()
