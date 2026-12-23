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

# ╔═╡ 89f32e22-93e2-4ed4-a78a-256694652f8e
y_hat = MLJ.predict(pipe, rows=test)

# ╔═╡ f0f64634-77df-4c00-9f4e-4c01f9b77330
round(rms(y_hat, y[test])^2, sigdigits=4)

# ╔═╡ 73a37f7e-b2f1-41e2-bab3-b06ab5407c1f
res = y_hat .- y[test]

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
