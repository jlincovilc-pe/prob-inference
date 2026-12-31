# # Random Variables

# ### Load packages

using Random
using Distributions
using CairoMakie
using StatsBase

# ## Discrete random variables

# ### Definition

X = Binomial(10, 0.5)

# ### Methods

rand(X)

#-

rand(X, 3)

#-

rand(X, 3, 4)

#-

pdf(X, 0:10)

#-

cdf(X, 11)

#-

mean(X)

#-

var(X)

#-

std(X)

# ### Visualize

# Visualize the probability mass function:

scatter(0:10, x -> pdf(X, x), strokecolor = :black, strokewidth = 1;
    axis = (; xticks = 0:10, xlabel = "x", ylabel = "Pr(X = x)"))

# Visualize the cumulative distribution function:

fig = lines(-1..11, x -> cdf(X, x);
    axis = (; xticks = 0:11, xlabel = "x", ylabel = "Pr(X ≤ x)"))
scatter!(0:10, x -> cdf(X, x))
fig

# Visualize the empirical probability

x = rand(X, 1000)
xfreq = [count(==(xu),x) for xu in 0:10]
scatter(0:10, xfreq, strokecolor = :black, strokewidth = 1;
    axis = (; xticks = 0:10, xlabel = "x", ylabel = "Pr(X = x)"))

# Compare the empirical and theoretical probability

n = 100000
x = rand(X, n)
xfreq = [count(==(xu),x) / n for xu in 0:10]
fig = scatter(0:10, xfreq, strokecolor = :black, strokewidth = 1, label = "empirical";
    axis = (; xticks = 0:10, xlabel = "x", ylabel = "Pr(X = x)"))
scatter!(0:10, pdf(X, 0:10), strokecolor = :black, strokewidth = 1, label = "theoretical")
axislegend()
fig

# ### Exercises

# #### Problem 1

X = Binomial(7, 0.3)
sum(pdf(X, 2:5))

# #### Problem 2

X = Hypergeometric(5, 15, 5)
pdf(X, 0)

# #### Problem 3

X = Poisson(120)
1 - cdf(X, 90)

# ## Continuous random variables

X = Normal(10, 3)

# Density function

xseq = -5:0.1:25
fig = band(xseq, pdf.(X, xseq), 0,
    axis = (xlabel = "x", ylabel = "f(x)", title = "N(10, 9)")
)
lines!(xseq, pdf.(X, xseq), linewidth = 2, color = :black)
fig

# cumulative distribution function

xseq = -5:0.1:25
fig = band(xseq, cdf.(X, xseq), 0,
    axis = (xlabel = "x", ylabel = "F(x)", title = "N(10, 9)")
)
lines!(xseq, cdf.(X, xseq), linewidth = 2, color = :black)
fig

# ## Truncated random variables

X = truncated(Normal(2, 3), lower = 0)

xseq = -5:0.1:25
fig = band(xseq, pdf.(X, xseq), 0,
    axis = (xlabel = "x", ylabel = "f(x)", title = "N(10, 9)")
)
fig

# ## Mixtures

groups = 1:3
probs = [0.3, 0.4, 0.3]
rvs = [Normal(-1,1.5), Normal(3,1), Normal(8,2)]

# Visualize

X = MixtureModel(rvs, probs)
hist(rand(X, n), bins = 200, normalization = :pdf)

# ## Multivariate normal

mu = [1.0, -1.0]
Sigma = [1.0 0.6; 0.6 2.0]
X = MvNormal(mu, Sigma)

# Realizations

rand(X)

#-

rand(X, 5)

#-

pdf(X, [1.0, -1.0])

#-

mean(X)

#-

cov(X)

#-

var(X)

# ### Visualize

# Realizations

n = 1000
x = rand(X, n)

fig = scatter(x[1, :], x[2, :], color = (:steelblue, 0.4);
    axis = (; xlabel = "x1", ylabel = "x2", title = "Samples from MvNormal(mu, Sigma)"))
fig

# Density

x1seq = -3:0.1:5
x2seq = -5:0.1:3
dens = [pdf(X, [x1, x2]) for x1 in x1seq, x2 in x2seq]

#-

fig = heatmap(x1seq, x2seq, dens;
    axis = (; xlabel = "x1", ylabel = "x2", title = "Density heatmap"))
contour!(x1seq, x2seq, dens, color = :white)
fig

#-

fig, ax, plt = contour(x1seq, x2seq, dens;
    axis = (; xlabel = "x1", ylabel = "x2", title = "Density contours"),
    levels = 8)
scatter!(ax, x[1, :], x[2, :], color = (:steelblue, 0.15))
fig

#-

surface(x1seq, x2seq, dens;
    axis = (type = Axis3, xlabel = "x1", ylabel = "x2", zlabel = "f(x)"))
