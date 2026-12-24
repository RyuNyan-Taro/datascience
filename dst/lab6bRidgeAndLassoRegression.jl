### A Pluto.jl notebook ###
# v1.1.2

using Markdown
using InteractiveUtils

# ╔═╡ 888db1bc-febb-11f1-8c25-0f6f0702f0c0
begin
	using Pkg
	Pkg.activate("../")
end

# ╔═╡ 62e01817-47ba-448f-b428-93b985fd2ff6
begin
	using MLJ
	import RDatasets: dataset
	using PrettyPrinting
	import Distributions as D
end

# ╔═╡ f7fb913e-ae33-403a-848e-04b07cd0c8df
using Plots

# ╔═╡ 4c79f10e-a704-46f4-ab7a-ab9a1bbb417d
begin
	LinearRegressor = @load LinearRegressor pkg=MLJLinearModels
	RidgeRegressor = @load RidgeRegressor pkg=MLJLinearModels
	LassoRegressor = @load LassoRegressor pkg=MLJLinearModels
end

# ╔═╡ f488e56e-0614-4527-996b-af17cf5eac13
begin
	hitters = dataset("ISLR", "Hitters")
	@show size(hitters)
	names(hitters) |> pprint
end

# ╔═╡ 601e593d-530e-41e5-b083-d3616358d960
y_raw, X_raw = unpack(hitters, ==(:Salary))

# ╔═╡ c64f6aed-02c6-4214-aa9a-af4c775041f6
no_miss = .!ismissing.(y_raw)

# ╔═╡ e8c6b99a-4e0e-4a65-baa6-50f1cdd6ed38
y = collect(skipmissing(y_raw))

# ╔═╡ 61815419-ea02-435e-a24b-e2245c8c35bd
X = X_raw[no_miss, :]

# ╔═╡ 4621c84f-2d70-4966-8056-52cfc7f7f645
train, test = partition(eachindex(y), 0.5, shuffle=true, rng=424)

# ╔═╡ 54c084c6-f736-4423-b01a-f70fbea8ea3c
begin
	plot(
		y, 
		seriestype=:scatter, 
		markershape = :circle, 
		legend=false, 
		size = (800, 600)
	)
	xlabel!("Index")
	ylabel!("Salary")
end

# ╔═╡ f855a0a1-c528-4d3d-9923-755b375aebdb
begin
	histogram(y, bins=50, normalize=true, label=false, size=(800, 600))
	xlabel!("Salary")
	ylabel!("Density")
	edfit = D.fit_mle(D.Exponential, y)
	_xx = range(minimum(y), 2500, length=100)
	yy = pdf.(edfit, _xx)
	plot!(
		_xx, 
		yy, 
		label = "Exponential distribution fit", 
		linecolor = :orange, 
		linewidth = 4
	)
end

# ╔═╡ 09a12c30-13cf-47eb-9245-d56b8cda26f1
Xc = coerce(X, autotype(X, rules=(:discrete_to_continuous,)))

# ╔═╡ 024d0f42-0988-4e7f-8b12-b187c53ac8cf
schema(X)

# ╔═╡ 3377a3ca-5c43-45ae-93b2-4657859ed2ef
schema(Xc)

# ╔═╡ 8ead3ff2-f033-4611-bfa3-29e83adf4474
model = Standardizer() |> OneHotEncoder() |> LinearRegressor()

# ╔═╡ daccce3a-7008-47ff-b4f3-2c9ec4131c62
pipe = machine(model, Xc, y)

# ╔═╡ 399737b3-c958-4799-bcef-a497fcd56418
fit!(pipe, rows=train)

# ╔═╡ c0cf52ee-f304-43f0-87ad-9f1a1185d8b1
md"# Basic Ridge"

# ╔═╡ 1bba63cf-0101-4fbf-9eb4-62656cc22f00
begin
	pipe.model.linear_regressor = RidgeRegressor()
	fit!(pipe, rows=train)
end

# ╔═╡ 2f97c96a-67fe-4f6c-b2e6-6650489d9dd4
r = range(
	model, 
	:(linear_regressor.lambda), 
	lower=1e-2, 
	upper=100, 
	scale=:log10
)

# ╔═╡ e1b74bc5-4340-4ca4-b3cd-65998bc4bd42
tm = TunedModel(
	model, 
	ranges=r, 
	tuning=Grid(resolution=50), 
	resampling=CV(nfolds=3, rng=4141),
	measure=rms
)

# ╔═╡ 3fbbcb92-ad45-4596-9ed4-ba1eef78d3aa
mtm = machine(tm, Xc, y)

# ╔═╡ e2975702-d309-44eb-b1b7-8ef6622420c5
fit!(mtm, rows=train)

# ╔═╡ bb0df610-b0a9-4835-b080-13a18298e40f
md"# Lasso Pipeline"

# ╔═╡ 52150a23-3811-4491-b8df-5873fd53aa17
mtm.model.linear_regressor = LassoRegressor()

# ╔═╡ e209ace2-d2ae-400a-b7f8-b73ee3d06999
mtm.model.model.linear_regressor = LassoRegressor()

# ╔═╡ f9f7e363-8ce3-4070-8f30-528dcf9c26f9
mtm.model.range = range(
	model, 
	:(linear_regressor.lambda), 
	lower=5, 
	upper=1000, 
	scale=:log10
)

# ╔═╡ 328c274e-e88d-4584-a332-f3e40941437b
fit!(mtm, rows=train)

# ╔═╡ 420d75d5-ecc5-40e2-8df5-208040dd221f
round(best_mdl.linear_regressor.lambda, sigdigits=4)

# ╔═╡ e76a3904-2f85-4138-a5ff-8421c743cf90
round(best_mdl.linear_regressor.lambda, sigdigits=4)

# ╔═╡ f0f64634-77df-4c00-9f4e-4c01f9b77330
round(rms(y_hat, y[test])^2, sigdigits=4)

# ╔═╡ 26017a69-bfa3-4c8d-9368-174a6ed2614a
round(rms(y_hat, y[test])^2, sigdigits=4)

# ╔═╡ 73157b7b-ee83-424e-b160-7f33475110ef
round(rms(y_hat, y[test])^2, sigdigits=4)

# ╔═╡ 88fee734-bfe3-45d1-8335-31dd7cac9ca2
begin
	plot(
		res, 
		line = :stem, 
		ylims = (-1300, 1000), 
		linewidth = 3,
		marker = :circle, 
		legend = false, 
		size = ((800, 600))
	)
	hline!([0], linewidth=2, color=:red)
	xlabel!("Index")
	ylabel!("Residual (y_hat - y)")
end

# ╔═╡ 9b851397-a3af-4f4e-9878-b6bf3baa5d05
begin
	histogram(
    res,
    bins = 30,
    normalize = true,
    color = :green,
    label = false,
    size = (800, 600),
    xlims = (-1100, 1100),
)

xx    = range(-1100, 1100, length = 100)
ndfit = D.fit_mle(D.Normal, res)
lfit  = D.fit_mle(D.Laplace, res)

plot!(xx, pdf.(ndfit, xx), linecolor = :orange, label = "Normal fit", linewidth = 3)
plot!(xx, pdf.(lfit, xx), linecolor = :magenta, label = "Laplace fit", linewidth = 3)
xlabel!("Residual (ŷ - y)")
ylabel!("Density")
end

# ╔═╡ 3137e264-ce3f-4c32-afef-21782840adb5
pdf.(ndfit, _xx)

# ╔═╡ dd02914c-44f3-4cff-9b8b-63b76ec7c678
ndfit

# ╔═╡ b2dfa030-6601-480a-ad1c-8f54ae3ab3e0
begin
	plot(
		res, 
		line=:stem, 
		xlims=(1, length(res)), 
		ylims=(-1400, 1000), 
		linewidth=3, 
		marker=:circle, 
		legend=false, 
		size=((800, 600))
	)

	hline!([0], linewidth=2, color=:red)
	xlabel!("Index")
	ylabel!("Residual (y_hat - y)")
end

# ╔═╡ e69b6413-2b0d-4c15-9eca-d01ab92a702e
round(rms(y_hat, y[test])^2, sigdigits=4)

# ╔═╡ beceadd4-a667-404f-ba15-86f7a9042538
coefs, intercept = fitted_params(mtm.fitresult).linear_regressor

# ╔═╡ ca1b133d-3810-4b97-a25a-5f16a4d662b3
begin
	@show coefs
	@show intercept
end

# ╔═╡ 23f1252c-fb36-4bb0-88c6-03bd9484ec2f
begin
	coef_vals = [c[2] for c in coefs]
	sum(coef_vals .≈ 0) / length(coefs)
end

# ╔═╡ 0a2d33be-9c3e-40bc-b151-176fb53ceb0e
begin
    all_names = [:AtBat, :Hits, :HmRun, :Runs, :RBI, :Walks, :Years,
            :CAtBat, :CHits, :CHmRun, :CRuns, :CRBI, :CWalks,
            :League__A, :League__N, :Div_E, :Div_W,
            :PutOuts, :Assists, :Errors, :NewLeague_A, :NewLeague_N]

    idxshow = collect(1:length(coef_vals))[abs.(coef_vals).>0]
    plot(
        coef_vals, 
        xticks=(idxshow, all_names), 
        legend=false, 
        xrotation=90, 
        line=:stem,
        marker=:circle,
        size=((800, 700))
    )
    hline!([0], linewidth=2, color=:red)
    ylabel!("Amplitude")
    xlabel!("Coefficient")
end

# ╔═╡ 2438d111-bbb1-46b9-baba-8f7fafeae96a
# ╠═╡ disabled = true
#=╠═╡
y_hat = MLJ.predict(mtm, rows=test)
  ╠═╡ =#

# ╔═╡ 095b650b-71cf-4dca-8374-98217fd89dcf
res = y_hat .- y[test]

# ╔═╡ 3eb79176-d186-418b-b4e7-dea2277235bd
best_mdl = fitted_params(mtm).best_model

# ╔═╡ 89f32e22-93e2-4ed4-a78a-256694652f8e
# ╠═╡ disabled = true
#=╠═╡
y_hat = MLJ.predict(pipe, rows=test)
  ╠═╡ =#

# ╔═╡ 73a37f7e-b2f1-41e2-bab3-b06ab5407c1f
# ╠═╡ disabled = true
#=╠═╡
res = y_hat .- y[test]
  ╠═╡ =#

# ╔═╡ 69663aa4-ff53-481a-b2ee-fcbe426493d0
# ╠═╡ disabled = true
#=╠═╡
y_hat = MLJ.predict(pipe, rows=test)
  ╠═╡ =#

# ╔═╡ 0085a1c7-a652-4383-914e-c86ed49c7ab8
# ╠═╡ disabled = true
#=╠═╡
best_mdl = fitted_params(mtm).best_model
  ╠═╡ =#

# ╔═╡ ee4e76ec-1865-4529-8b59-6a0d3a9bf24e
y_hat = MLJ.predict(mtm, rows=test)

# ╔═╡ Cell order:
# ╠═888db1bc-febb-11f1-8c25-0f6f0702f0c0
# ╠═62e01817-47ba-448f-b428-93b985fd2ff6
# ╠═4c79f10e-a704-46f4-ab7a-ab9a1bbb417d
# ╠═f488e56e-0614-4527-996b-af17cf5eac13
# ╠═601e593d-530e-41e5-b083-d3616358d960
# ╠═c64f6aed-02c6-4214-aa9a-af4c775041f6
# ╠═e8c6b99a-4e0e-4a65-baa6-50f1cdd6ed38
# ╠═61815419-ea02-435e-a24b-e2245c8c35bd
# ╠═4621c84f-2d70-4966-8056-52cfc7f7f645
# ╠═f7fb913e-ae33-403a-848e-04b07cd0c8df
# ╠═54c084c6-f736-4423-b01a-f70fbea8ea3c
# ╠═f855a0a1-c528-4d3d-9923-755b375aebdb
# ╠═09a12c30-13cf-47eb-9245-d56b8cda26f1
# ╠═024d0f42-0988-4e7f-8b12-b187c53ac8cf
# ╠═3377a3ca-5c43-45ae-93b2-4657859ed2ef
# ╠═8ead3ff2-f033-4611-bfa3-29e83adf4474
# ╠═daccce3a-7008-47ff-b4f3-2c9ec4131c62
# ╠═399737b3-c958-4799-bcef-a497fcd56418
# ╠═89f32e22-93e2-4ed4-a78a-256694652f8e
# ╠═f0f64634-77df-4c00-9f4e-4c01f9b77330
# ╠═73a37f7e-b2f1-41e2-bab3-b06ab5407c1f
# ╠═88fee734-bfe3-45d1-8335-31dd7cac9ca2
# ╠═9b851397-a3af-4f4e-9878-b6bf3baa5d05
# ╠═3137e264-ce3f-4c32-afef-21782840adb5
# ╠═dd02914c-44f3-4cff-9b8b-63b76ec7c678
# ╟─c0cf52ee-f304-43f0-87ad-9f1a1185d8b1
# ╠═1bba63cf-0101-4fbf-9eb4-62656cc22f00
# ╠═69663aa4-ff53-481a-b2ee-fcbe426493d0
# ╠═26017a69-bfa3-4c8d-9368-174a6ed2614a
# ╠═2f97c96a-67fe-4f6c-b2e6-6650489d9dd4
# ╠═e1b74bc5-4340-4ca4-b3cd-65998bc4bd42
# ╠═3fbbcb92-ad45-4596-9ed4-ba1eef78d3aa
# ╠═e2975702-d309-44eb-b1b7-8ef6622420c5
# ╠═0085a1c7-a652-4383-914e-c86ed49c7ab8
# ╠═420d75d5-ecc5-40e2-8df5-208040dd221f
# ╠═2438d111-bbb1-46b9-baba-8f7fafeae96a
# ╠═73157b7b-ee83-424e-b160-7f33475110ef
# ╠═095b650b-71cf-4dca-8374-98217fd89dcf
# ╠═b2dfa030-6601-480a-ad1c-8f54ae3ab3e0
# ╟─bb0df610-b0a9-4835-b080-13a18298e40f
# ╠═52150a23-3811-4491-b8df-5873fd53aa17
# ╠═e209ace2-d2ae-400a-b7f8-b73ee3d06999
# ╠═f9f7e363-8ce3-4070-8f30-528dcf9c26f9
# ╠═328c274e-e88d-4584-a332-f3e40941437b
# ╠═3eb79176-d186-418b-b4e7-dea2277235bd
# ╠═e76a3904-2f85-4138-a5ff-8421c743cf90
# ╠═ee4e76ec-1865-4529-8b59-6a0d3a9bf24e
# ╠═e69b6413-2b0d-4c15-9eca-d01ab92a702e
# ╠═beceadd4-a667-404f-ba15-86f7a9042538
# ╠═ca1b133d-3810-4b97-a25a-5f16a4d662b3
# ╠═23f1252c-fb36-4bb0-88c6-03bd9484ec2f
# ╠═0a2d33be-9c3e-40bc-b151-176fb53ceb0e
