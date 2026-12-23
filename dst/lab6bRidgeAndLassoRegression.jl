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
	xx = range(minimum(y), 2500, length=100)
	yy = pdf.(edfit, xx)
	plot!(
		xx, 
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
