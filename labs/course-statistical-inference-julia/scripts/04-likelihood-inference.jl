# # Likelihood-based inference
#
# ## Time to capture prey

# ### Load packages

using Distributions
using DataFrames
using CairoMakie
using Random
using Optim
using ADTypes
using ForwardDiff
using GLM
import CSV

path_root = isdir(joinpath(@__DIR__, "data")) ? @__DIR__() : dirname(@__DIR__)

# ### Read data
#
# Simulated data corresponding to the time fur seals need to capture their first prey.

data = CSV.read(joinpath(path_root, "data", "simulated", "time-to-capture.csv"), DataFrame)

# Lets obtain some descriptive information about the data.

n = nrow(data)
describe(data)

# Visualize histogram of time to capture prey.

hist(data.time, bins = 10,
    axis = (title = "Time-to-capture prey", xlabel = "time (sec)", ylabel = "frequency"))
vlines!([mean(data.time)], label = "mean", color = :red)
axislegend()
current_figure()

# ### Log-likelihood function
#
# Assuming the following model
# \begin{equation}
#   Y_i \sim Exponential(\theta).
# \end{equation}
# The parameter $\theta$ represents the mean time-to-capture in the population under
# analysis. The log-likelihood function for the observed data is plotted below.

timeloglike(θ) = sum(logpdf.(Exponential(θ), data.time))
θgrid1 = range(5, 120, length = 300)
lines(θgrid1, timeloglike.(θgrid1),
    axis = (title = "Log-likelihood function", xlabel = "θ", ylabel = "l(θ)"))
current_figure()

# ### Compare theoretical model and empirical data

# Define a function to compare the empirical data with the theoretical model for a
# specific value of the parameter $\theta$.

function plotloglike(θ0)
    fig = Figure()
    ax1 = Axis(fig[1, 1], title = "Comparison")
    hist!(ax1, data.time, bins = 10, normalization = :pdf, label = "Empirical")
    lines!(ax1, θgrid1, x -> pdf(Exponential(θ0), x), color = :red, label = "Theoretical")
    axislegend(ax1)
    ax2 = Axis(fig[1, 2], title = "Log-likelihood function", xlabel = "θ", ylabel = "l(θ)")
    lines!(ax2, θgrid1, timeloglike.(θgrid1))
    scatter!(ax2, [θ0], [timeloglike(θ0)], color = :red)
    fig
end

# The log-likelihood function evaluated at $\theta = 10$ is a low value indicating that
# the theoretical model and the observed data do not seem compatible.

plotloglike(10)

# The log-likelihood function evaluated at $\theta = 80$ is a low value indicating that
# the theoretical model and the observed data do not seem compatible.

plotloglike(80)

# The log-likelihood function evaluated at $\theta = 27$ is a high value indicating that
# the theoretical model and the observed data seem more compatible than with other values
# for $\theta$.

plotloglike(27)

# ### Maximum likelihood estimator

# Obtaining the maximum likelihood estimate analytically.

θ_estimate = mean(data.time)

# Obtaining the maximum likelihood estimate using a optimization method.

initial = [log(10)]
@time out = optimize(x -> -timeloglike(exp(first(x))), initial, Newton(); autodiff = AutoForwardDiff())
estimate = exp.(Optim.minimizer(out))

# ### Confidence interval

Iₒ = ForwardDiff.hessian(x -> timeloglike(first(x)), estimate)
est_var = 1 / (-Iₒ[1,1])
#-
α = 0.05
z = quantile(Normal(0,1), 1 - α/2)
#-
[estimate[1] - sqrt(est_var) * z, estimate[1] + sqrt(est_var) * z]

# It might be better to use the deviance to create confidence intervals for this case.

mydeviance(θ) = 2 * (timeloglike(first(estimate)) - timeloglike(θ))
θgrid2 = range(12, 65, length = 300)
lines(θgrid2, mydeviance.(θgrid2), label = "Deviance",
    axis = (xlabel = "θ",))
hlines!([quantile(Chisq(1), 1 - α)], label = "Threshold", color = :red, linestyle = :dash)
axislegend();
current_figure()


# ### Using GLM package

glm1 = glm(@formula(time ~ 1), data, Gamma(), LogLink())
#-
exp.(coef(glm1))
#-
confint(glm1)
#-
dispersion(glm1.model)

# ## Time to capture prey with one predictor

# ### Load packages

using Distributions
using DataFrames
using CairoMakie
using Random
using Optim
using ADTypes
using ForwardDiff
using GLM
import CSV


# ### Read data
#
# Simulated data corresponding to the time fur seals need to capture their first prey.

data = CSV.read(joinpath(path_root, "data", "simulated", "time-to-capture.csv"), DataFrame)

# Lets obtain some descriptive information about the data.

n = nrow(data)
describe(data)

# Visualize the relationship of time to capture prey and age.

scatter(data.age, data.time,
    axis = (title = "Time-to-capture prey", xlabel = "fur seal age (months)", ylabel = "time (sec)"))
current_figure()

# ### Log-likelihood function

# Defining the log-likelihood for the more complex model

timeloglike2(θ) = sum(logpdf.(Exponential.(exp.(θ[1] .+ θ[2] * data.age)), data.time))

# Evaluate the log-likelihood function in a grid of possible values for the parameters.

θ1 = range(10, 11.5, 200)
θ2 = range(-0.048, -0.035, 200)
θgrid = [[i, j] for i in θ1 for j in θ2]
loglikegrid = reshape(timeloglike2.(θgrid), length(θ2), length(θ1))

fig = Figure()
ax = Axis(fig[1, 1], title = "Log-likelihood function", xlabel = "β₀", ylabel = "β₁")
plt = contourf!(ax, θ1, θ2, permutedims(loglikegrid), colormap = Reverse(:RdBu), levels = 20)
Colorbar(fig[1, 2], plt)
fig

# ### Maximum likelihood estimator

initial = [20, -0.1]
out = optimize(x -> -timeloglike2(x), initial, Newton(); autodiff = AutoForwardDiff())
estimate = Optim.minimizer(out)
#-
scatter!(ax, [estimate[1]], [estimate[2]], color = :black, marker = :xcross, markersize = 15)
fig

# Interpreting the intercept.

exp(estimate[1])

#-

print(minimum(data.age))
exp(estimate[1] + estimate[2] * minimum(data.age))

# Interpreting the slope.

exp(estimate[2])

#-

exp(12 * estimate[2])

# Visualize the estimated mean

mean_time(age) = exp(estimate[1] + estimate[2] * age)

scatter(data.age, data.time, label = "data",
    axis = (title = "Time-to-capture prey", xlabel = "fur seal age (months)", ylabel = "time (sec)"))
agegrid = range(extrema(data.age)..., length = 200)
lines!(agegrid, mean_time.(agegrid), label = "estimated mean", color = :red)
axislegend()
current_figure()

# ### Confidence intervals

# H = ForwardDiff.hessian(timeloglike2, estimate)

Iₒ = ForwardDiff.hessian(timeloglike2, estimate)
Σ = inv(-Iₒ)

#-
α = 0.05
z = quantile(Normal(0,1), 1 - α/2)
#-
[estimate[1] - sqrt(Σ[1,1]) * z, estimate[1] + sqrt(Σ[1,1]) * z]
#-
[estimate[2] - sqrt(Σ[2,2]) * z, estimate[2] + sqrt(Σ[2,2]) * z]

# ### Using GLM package

glm1 = glm(@formula(time ~ age), data, Gamma(), LogLink())
#-
exp.(coef(glm1))
#-
confint(glm1)
#-
dispersion(glm1.model)

# ## Time to capture prey with predictors

# ### Load packages

using Distributions
using DataFrames
using Chain
using CairoMakie
using Random
using Optim
using ADTypes
using ForwardDiff
using GLM
import CSV


# ### Read data
#
# Simulated data corresponding to the time fur seals need to capture their first prey.

data = CSV.read(joinpath(path_root, "data", "simulated", "time-to-capture.csv"), DataFrame)

# Lets add some ficticious predictors.

n = nrow(data)
data = @chain begin
    transform(data, (x -> randn(n, 3)))
    rename(["x$i" => "pred$i" for i in 1:3])
end

# Lets obtain some descriptive information about the data.

describe(data)

# ### Log-likelihood function

# Defining the log-likelihood for the more complex model
X = Matrix(select(data, :age, r"^pred"))
timeloglike3(θ) = sum(logpdf.(Exponential.(exp.(θ[1] .+ X * θ[2:end])), data.time))

# ### Maximum likelihood estimator

initial = [21.12, -0.1, 0.0, 0.0, 0.0]
out = optimize(x -> -timeloglike3(x), initial, Newton(); autodiff = AutoForwardDiff())
estimate = Optim.minimizer(out)

# ### Confidence intervals

Iₒ = ForwardDiff.hessian(timeloglike3, estimate)
Σ = inv(-Iₒ)

#-
α = 0.05
z = quantile(Normal(0,1), 1 - α/2)
#-
[estimate[1] - sqrt(Σ[1,1]) * z, estimate[1] + sqrt(Σ[1,1]) * z]
#-
[estimate[2] - sqrt(Σ[2,2]) * z, estimate[2] + sqrt(Σ[2,2]) * z]
#-
[estimate[3] - sqrt(Σ[3,3]) * z, estimate[3] + sqrt(Σ[3,3]) * z]
#-
[estimate[4] - sqrt(Σ[4,4]) * z, estimate[4] + sqrt(Σ[4,4]) * z]
#-
[estimate[5] - sqrt(Σ[5,5]) * z, estimate[5] + sqrt(Σ[5,5]) * z]

# ### Using GLM package

glm1 = glm(@formula(time ~ age + pred1 + pred2 + pred3), data, Gamma(), LogLink())
#-
exp.(coef(glm1))
#-
confint(glm1)
#-
dispersion(glm1.model)
