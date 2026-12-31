# # Sampling distributions

# ### Load packages

using Distributions
using CairoMakie

# ## Sampling distribution of the mean: Normal population

mu = 10
sigma = 3
n = 2
X = Normal(mu, sigma)

#-

samples = rand(X, 50000, n)
mean_samples = mean(samples, dims = 2)

#-

fig = hist(vec(mean_samples), bins = 100, normalization = :pdf);
lines!(minimum(mean_samples)..maximum(mean_samples),
       x -> pdf(Normal(mu, sigma/sqrt(n)), x), color = :red)
fig

# ## Sampling distribution of the mean: non-normal population

mu = 5
sigma = 1
n = 100
X = LogNormal(mu, sigma)

#-

samples = rand(X, 50000, n)
mean_samples = mean(samples, dims = 2)

#-

fig = hist(vec(mean_samples), bins = 100, normalization = :pdf);
lines!(minimum(mean_samples)..maximum(mean_samples),
       x -> pdf(Normal(mean(X), std(X)/sqrt(n)), x), color = :red);
fig

# ## Sampling distribution of a proportion

p = 0.9
n = 3000
X = Bernoulli(p)

#-

samples = rand(X, 50000, n)
mean_samples = mean(samples, dims = 2)

#-

fig = hist(vec(mean_samples), bins = 30, normalization = :pdf)
lines!(minimum(mean_samples)..maximum(mean_samples),
       x -> pdf(Normal(mean(X), std(X)/sqrt(n)), x), color = :red)
fig

# ## Sampling distribution of the variance (normal population)

mu = 10
sigma = 3
n = 5
X = Normal(mu, sigma)

#-

samples = rand(X, 50000, n)
var_samples = var(samples, dims = 2) * (n-1)/sigma^2

#-

fig = hist(vec(var_samples), bins = 100, normalization = :pdf)
lines!(0..40, x -> pdf(Chisq(n-1), x), color = :red)
fig

# ## Confidence intervals: coverage under repeated sampling

# ### Normal population

mu = 10
sigma = 3
n = 30
X = Normal(mu, sigma)

alpha = 0.05
tcrit = quantile(TDist(n - 1), 1 - alpha/2)

#-

samples = rand(X, 10000, n)
mean_samples = mean(samples, dims = 2)
std_samples = std(samples, dims = 2)

#-

lower = vec(mean_samples) .- tcrit .* vec(std_samples) ./ sqrt(n)
upper = vec(mean_samples) .+ tcrit .* vec(std_samples) ./ sqrt(n)
covers = (lower .<= mu) .& (mu .<= upper)
mean(covers)

#-

nshow = 200
idx = 1:nshow

fig2 = Figure();
ax = Axis(fig2[1, 1], xlabel = "sample", ylabel = "mean ± CI");
rangebars!(ax, idx, lower[idx], upper[idx],
           color = ifelse.(covers[idx], :steelblue, :red));
scatter!(ax, idx, vec(mean_samples)[idx], color = :black, markersize = 5);
hlines!(ax, [mu], color = :black, linestyle = :dash);
fig2

# ### Non-normal population

mu = 5
sigma = 1
n = 5000
X = LogNormal(mu, sigma)

alpha = 0.05
tcrit = quantile(TDist(n - 1), 1 - alpha/2)

#-

samples = rand(X, 2000, n)
mean_samples = mean(samples, dims = 2)
std_samples = std(samples, dims = 2)

#-

lower = vec(mean_samples) .- tcrit .* vec(std_samples) ./ sqrt(n)
upper = vec(mean_samples) .+ tcrit .* vec(std_samples) ./ sqrt(n)
covers = (lower .<= mean(X)) .& (mean(X) .<= upper)
mean(covers)

#-

nshow = 200
idx = 1:nshow

fig2 = Figure();
ax = Axis(fig2[1, 1], xlabel = "sample", ylabel = "mean ± CI");
rangebars!(ax, idx, lower[idx], upper[idx],
           color = ifelse.(covers[idx], :steelblue, :red));
scatter!(ax, idx, vec(mean_samples)[idx], color = :black, markersize = 5);
hlines!(ax, [mean(X)], color = :black, linestyle = :dash);
fig2
