### A Pluto.jl notebook ###
# v1.1.1

using Markdown
using InteractiveUtils

# ╔═╡ 67352dec-fdfd-11f1-be64-a192726cc6fa
begin
	using Pkg
	Pkg.activate("../")
end

# ╔═╡ c2000177-08e3-4a9b-b17e-4510ae75344b
begin
	using MLJ
	import RDatasets: dataset
	import DataFrames: DataFrame, select
end

# ╔═╡ bca7f55c-4c7f-4878-a0fa-419246b9e6e9
using Plots

# ╔═╡ 7f227085-5609-4c97-8990-45743c528193
begin
	auto = dataset("ISLR", "Auto")
	y, X = unpack(auto, ==(:MPG))
	train, test = partition(eachindex(y), 0.5, shuffle=true, rng=444)
end

# ╔═╡ efaf708b-ad28-4c31-ab41-20906830a8bd
LR = @load LinearRegressor pkg=MLJLinearModels

# ╔═╡ 8f86a793-4be7-4207-ba0f-fe4d194b76c0
begin
	plot(X.Horsepower, y, seriestype=:scatter, legend=false, size=(800, 600))
	xlabel!("Horsepower")
	ylabel!("MPG")
end

# ╔═╡ bfe75a73-671a-476b-8269-eb4917535e1f
begin
	lm = LR()
	mlm = machine(lm, select(X, :Horsepower), y)
	fit!(mlm, rows=train)
	rms(MLJ.predict(mlm, rows=test), y[test])^2
end

# ╔═╡ 573c2107-3e58-4ab2-a04d-1d97884d166e
begin
	xx = (Horsepower=range(50, 225, length=100) |> collect, )
	yy = MLJ.predict(mlm, xx)
	
	plot(X.Horsepower, y, seriestype=:scatter, legend=false, size=(800, 600))
	plot!(xx.Horsepower, yy, legend=false, linewidth=3, color=:orange)
	xlabel!("Horsepower")
	ylabel!("MPG")
end

# ╔═╡ Cell order:
# ╠═67352dec-fdfd-11f1-be64-a192726cc6fa
# ╠═c2000177-08e3-4a9b-b17e-4510ae75344b
# ╠═7f227085-5609-4c97-8990-45743c528193
# ╠═efaf708b-ad28-4c31-ab41-20906830a8bd
# ╠═bca7f55c-4c7f-4878-a0fa-419246b9e6e9
# ╠═8f86a793-4be7-4207-ba0f-fe4d194b76c0
# ╠═bfe75a73-671a-476b-8269-eb4917535e1f
# ╠═573c2107-3e58-4ab2-a04d-1d97884d166e
