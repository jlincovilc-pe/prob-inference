# # Likelihood-based inference: examples

# ### Load packages

using Random
using Statistics
using Distributions
using CairoMakie
using Roots
using Optim

# ## Normal model

# ### Sample data from a normal distribution

Random.seed!(123)

n = 30
true_mu = 5.0
true_sigma = 2.0
x = rand(Normal(true_mu, true_sigma), n)

# ### Visualize the likelihood of the data

function loglik(mu, sigma, x)
    sigma <= 0 && return -Inf
    sum(logpdf.(Normal(mu, sigma), x))
end

mu_grid = range(minimum(x) - 2, maximum(x) + 2, length = 200)
sigma_grid = range(0.1, 2 * std(x), length = 200)
ll_surface = [loglik(mu, sigma, x) for mu in mu_grid, sigma in sigma_grid]

fig = Figure(size = (600, 450));
ax = Axis(fig[1, 1], xlabel = "μ", ylabel = "σ", title = "Log-likelihood surface");
hm = heatmap!(ax, mu_grid, sigma_grid, ll_surface,
    colormap = :RdBu, colorrange = (maximum(ll_surface) - 300, maximum(ll_surface)));
Colorbar(fig[1, 2], hm, label = "log-likelihood")
fig

# ### Point estimates (MLE)

mu_hat = mean(x)
sigma_hat = std(x, corrected = false)  # MLE divides by n, not n-1

println("MLE:  mu = $(round(mu_hat, digits = 4)), ",
        "sigma = $(round(sigma_hat, digits = 4))")

scatter!(ax, [mu_hat], [sigma_hat], color = :orange, markersize = 12, label = "MLE");
axislegend(ax);
fig

# ### Confidence intervals based on normality (Wald, using expected Fisher info)
#
# For $N(\mu, \sigma^2)$: $I(\mu) = n/\sigma^2$, $I(\sigma) = 2n/\sigma^2$, so
# $se(\hat\mu) = \hat\sigma/\sqrt{n}$, $se(\hat\sigma) = \hat\sigma/\sqrt{2n}$.

z_crit = quantile(Normal(), 0.975)
se_mu = sigma_hat / sqrt(n)
se_sigma = sigma_hat / sqrt(2n)

mu_ci_wald = (mu_hat - z_crit * se_mu, mu_hat + z_crit * se_mu)
sigma_ci_wald = (sigma_hat - z_crit * se_sigma, sigma_hat + z_crit * se_sigma)

println("Wald 95% CI for mu:    ", round.(mu_ci_wald, digits = 4))
println("Wald 95% CI for sigma: ", round.(sigma_ci_wald, digits = 4))

# ### Profile log-likelihoods for the mean and the variance

function profile_mu(mu, x)
    n = length(x)
    sigma2_hat = mean((x .- mu) .^ 2)
    -n / 2 * log(2pi) - n / 2 * log(sigma2_hat) - n / 2
end

function profile_sigma(sigma, x)
    sigma <= 0 && return -Inf
    n = length(x)
    xbar = mean(x)
    s2 = mean((x .- xbar) .^ 2)
    -n / 2 * log(2pi) - n * log(sigma) - n * s2 / (2 * sigma^2)
end

fig_profile_fns = Figure(size = (900, 400))

ax_profile_mu = Axis(fig_profile_fns[1, 1], xlabel = "μ", ylabel = "profile log-likelihood",
                      title = "Profile log-likelihood of μ")
lines!(ax_profile_mu, mu_grid, profile_mu.(mu_grid, Ref(x)))
scatter!(ax_profile_mu, [mu_hat], [profile_mu(mu_hat, x)], color = :red, label = "MLE")
axislegend(ax_profile_mu)

ax_profile_sigma = Axis(fig_profile_fns[1, 2], xlabel = "σ", ylabel = "profile log-likelihood",
                         title = "Profile log-likelihood of σ")
lines!(ax_profile_sigma, sigma_grid, profile_sigma.(sigma_grid, Ref(x)))
scatter!(ax_profile_sigma, [sigma_hat], [profile_sigma(sigma_hat, x)], color = :red,
         label = "MLE")
axislegend(ax_profile_sigma)

fig_profile_fns

# ### Confidence intervals based on the deviance (likelihood-ratio)
#
# $2(l_{max} - l_p(\theta)) \sim \chi^2_1$ under $H_0: \theta = \hat\theta$, so
# $CI = \{\theta : l_p(\theta) \geq l_{max} - \chi^2_{1,0.95}/2\}$.

ll_max = loglik(mu_hat, sigma_hat, x)
threshold = ll_max - quantile(Chisq(1), 0.95) / 2

mu_lo = find_zero(mu -> profile_mu(mu, x) - threshold, (minimum(x) - 5, mu_hat))
mu_hi = find_zero(mu -> profile_mu(mu, x) - threshold, (mu_hat, maximum(x) + 5))
mu_ci_deviance = (mu_lo, mu_hi)

sigma_lo = find_zero(sigma -> profile_sigma(sigma, x) - threshold, (1e-3, sigma_hat))
sigma_hi = find_zero(sigma -> profile_sigma(sigma, x) - threshold, (sigma_hat, 5 * sigma_hat))
sigma_ci_deviance = (sigma_lo, sigma_hi)

println("Deviance 95% CI for mu:    ", round.(mu_ci_deviance, digits = 4))
println("Deviance 95% CI for sigma: ", round.(sigma_ci_deviance, digits = 4))

# Plot both profiles with the deviance threshold and the two types of CI

fig_profiles = Figure(size = (900, 400))

ax_mu = Axis(fig_profiles[1, 1], xlabel = "μ", ylabel = "profile log-likelihood",
             title = "Profile log-likelihood of μ")
mu_vals = range(mu_ci_deviance[1] - 1, mu_ci_deviance[2] + 1, length = 300)
lines!(ax_mu, mu_vals, profile_mu.(mu_vals, Ref(x)), label = "l_p(μ)")
hlines!(ax_mu, [threshold], color = :gray, linestyle = :dash, label = "deviance cutoff")
vlines!(ax_mu, [mu_ci_deviance...], color = :orange, linestyle = :dot,
        label = "deviance CI")
vlines!(ax_mu, [mu_ci_wald...], color = :green, linestyle = :dashdot,
        label = "Wald CI")
scatter!(ax_mu, [mu_hat], [ll_max], color = :red, label = "MLE")
axislegend(ax_mu, position = :rb, framevisible = false)

ax_sigma = Axis(fig_profiles[1, 2], xlabel = "σ", ylabel = "profile log-likelihood",
                 title = "Profile log-likelihood of σ")
sigma_vals = range(max(1e-3, sigma_ci_deviance[1] - 1), sigma_ci_deviance[2] + 1,
                    length = 300)
lines!(ax_sigma, sigma_vals, profile_sigma.(sigma_vals, Ref(x)), label = "l_p(σ)")
hlines!(ax_sigma, [threshold], color = :gray, linestyle = :dash, label = "deviance cutoff")
vlines!(ax_sigma, [sigma_ci_deviance...], color = :orange, linestyle = :dot,
        label = "deviance CI")
vlines!(ax_sigma, [sigma_ci_wald...], color = :green, linestyle = :dashdot,
        label = "Wald CI")
scatter!(ax_sigma, [sigma_hat], [ll_max], color = :red, label = "MLE")
axislegend(ax_sigma, position = :rb, framevisible = false)
fig_profiles

# ## Likelihood-ratio test: comparing two independent normal samples
#
# $H_0: \mu_1 = \mu_2 = \mu$ (common mean, each sample keeps its own $\sigma$) against
# $H_1$: $\mu_1, \mu_2$ unrestricted (each sample fit separately).
#
# LRT statistic: $2(l_1(H_1) - l_1(H_0)) \sim \chi^2_{df}$, $df$ = #params($H_1$) - #params($H_0$).

Random.seed!(456)

n1, n2 = 40, 35
true_mu1, true_sigma1 = 25.0, 2.0
true_mu2, true_sigma2 = 30.0, 2.0

x1 = rand(Normal(true_mu1, true_sigma1), n1)
x2 = rand(Normal(true_mu2, true_sigma2), n2)

# Unrestricted ($H_1$): mu1, sigma1, mu2, sigma2 all fit separately (4 parameters)
mu1_hat, sigma1_hat = mean(x1), std(x1, corrected = false)
mu2_hat, sigma2_hat = mean(x2), std(x2, corrected = false)
ll_unrestricted = loglik(mu1_hat, sigma1_hat, x1) + loglik(mu2_hat, sigma2_hat, x2)

# Restricted ($H_0$): common mu, sigma1 and sigma2 still fit separately (3 parameters)
function loglik_common_mu(mu, x1, x2)
    sigma1_hat = sqrt(mean((x1 .- mu) .^ 2))
    sigma2_hat = sqrt(mean((x2 .- mu) .^ 2))
    loglik(mu, sigma1_hat, x1) + loglik(mu, sigma2_hat, x2)
end

x_all = vcat(x1, x2)
opt_common_mu = optimize(mu -> -loglik_common_mu(mu, x1, x2),
                          minimum(x_all), maximum(x_all))
mu_common_hat = Optim.minimizer(opt_common_mu)
ll_restricted = loglik_common_mu(mu_common_hat, x1, x2)

df_lrt = 1
lrt_stat = 2 * (ll_unrestricted - ll_restricted)
p_value = 1 - cdf(Chisq(df_lrt), lrt_stat)

println()
println("Sample 1: mu1_hat = $(round(mu1_hat, digits = 4)), ",
        "sigma1_hat = $(round(sigma1_hat, digits = 4))")
println("Sample 2: mu2_hat = $(round(mu2_hat, digits = 4)), ",
        "sigma2_hat = $(round(sigma2_hat, digits = 4))")
println("Common mu under H0: $(round(mu_common_hat, digits = 4))")
println("LRT statistic = $(round(lrt_stat, digits = 4)) on $df_lrt df, ",
        "p-value = $(round(p_value, digits = 4))")
println(p_value < 0.05 ? "Reject H0: means differ (α = 0.05)" :
        "Fail to reject H0: no evidence the means differ (α = 0.05)")

# Visualize the null distribution of the LRT statistic and the observed value

crit_value = quantile(Chisq(df_lrt), 0.95)
x_max = max(lrt_stat, crit_value) * 1.3 + 1
x_dens = range(1e-3, x_max, length = 400)
dens = pdf.(Chisq(df_lrt), x_dens)

fig_lrt = Figure(size = (600, 400))
ax_lrt = Axis(fig_lrt[1, 1], xlabel = "Λ", ylabel = "density",
              title = "Null distribution of the LRT statistic (χ²₁)")
lines!(ax_lrt, x_dens, dens, color = :steelblue, label = "χ²₁ density")

x_reject = range(crit_value, x_max, length = 100)
band!(ax_lrt, x_reject, zeros(length(x_reject)), pdf.(Chisq(df_lrt), x_reject),
      color = (:red, 0.2), label = "rejection region (α = 0.05)")

vlines!(ax_lrt, [crit_value], color = :gray, linestyle = :dash,
        label = "5% critical value")
vlines!(ax_lrt, [lrt_stat], color = :red, linewidth = 2,
        label = "observed Λ = $(round(lrt_stat, digits = 2))")
axislegend(ax_lrt)
fig_lrt

# ## Likelihood-ratio test: comparing two Poisson means
#
# $H_0: \lambda_1 = \lambda_2 = \lambda$ against $H_1$: $\lambda_1, \lambda_2$ unrestricted.

n = 20
x = rand(Poisson(10), n)
y = rand(Poisson(15), n)

#-

x_mean = mean(x)
y_mean = mean(y)
c_mean = x_mean + y_mean

#-

w = 2n * (x_mean * log(x_mean) + y_mean * log(y_mean) - (c_mean) * log(c_mean / 2))
#-
w > quantile(Chisq(1), 1 - 0.05)

#-

fig = lines(0.1..30, x -> pdf(Chisq(1), x),
    axis = (xlabel = "w", ylabel = "density", title = "Null distribution of the LRT statistic"))
vlines!([w], color = :red, label = "observed w")
vlines!([quantile(Chisq(1), 1 - 0.05)], color = :black, label = "5% critical value")
axislegend()
fig

#-

# P-value
1 - cdf(Chisq(1), w)
