# # Likelihood function: basic concepts

# ### Load packages

using Distributions
using CairoMakie
using Random

# ## Exponential model

# Log-likelihood

function log_exponential(y)
    n = length(y)
    θ -> - length(y) * log(θ) - sum(y) / θ
end

# Create data

Random.seed!(10)
n = 100
Y = Exponential(30)
y = rand(Y, n)
#-
loglike = log_exponential(y)

# ### Visualize the likelihood function

fig = Figure();
Axis(fig[1,1], title = "Histogram of observations")
hist!(y)
Axis(fig[1,2], title = "Likelihood function", xlabel = "θ", ylabel = "L(θ)")
lines!(9..50, x -> exp(loglike(x)))
fig

# ### Visualize the log-likelihood function

fig = Figure()
Axis(fig[1,1], title = "Histogram of observations")
hist!(y)
Axis(fig[1,2], title = "Log-likelihood function", xlabel = "θ", ylabel = "l(θ)")
lines!(9..180, loglike)
fig

# ### Interpreting the log-likelihood function

function plot_loglike(θ)
    fig = Figure()
    Axis(fig[1,1], title = "Histogram of observations")
    hist!(y, normalization = :pdf)
    lines!(0..115, x -> pdf(Exponential(θ), x), color = :red)
    Axis(fig[1,2], title = "Log-likelihood function", xlabel = "θ", ylabel = "l(θ)")
    lines!(9..180, loglike)
    scatter!([θ], [loglike(θ)], color = :red)
    fig
end

plot_loglike(170)
#-
plot_loglike(100)
#-
plot_loglike(50)
#-
plot_loglike(30)
#-
plot_loglike(10)

# ### The log-likelihood is a function of θ for a fixed sample
#
# Different samples give different log-likelihood functions.

fig = lines(9..180, log_exponential(y), label = "Observed sample 1",
    axis = (xlabel = "θ", ylabel = "l(θ)"))
lines!(9..180, log_exponential(rand(Y, n)), label = "Observed sample 2")
axislegend()
fig

# ### Score function

function score_exponential(y)
    n = length(y)
    θ -> - length(y) / θ + sum(y) / θ^2
end

#-

fig = Figure()
Axis(fig[1,1], title = "Log-likelihood function", xlabel = "θ", ylabel = "l(θ)")
lines!(9..100, log_exponential(y))
Axis(fig[1,2], title = "Score function", xlabel = "θ", ylabel = "U(θ)")
lines!(9..100, score_exponential(y))
fig

# ### Fisher information

function fisher_exponential(y)
    n = length(y)
    θ -> (n / (θ^2))
end

fig = Figure()
Axis(fig[1,1], title = "Log-likelihood function", xlabel = "θ", ylabel = "l(θ)")
lines!(9..100, log_exponential(y))
Axis(fig[1,2], title = "Fisher information", xlabel = "θ", ylabel = "I(θ)")
lines!(9..100, fisher_exponential(y))
fig
