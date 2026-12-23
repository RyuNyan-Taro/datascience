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

# ╔═╡ 20512bbe-5429-464d-b334-3e1cd8cff29c
begin
	hp = X.Horsepower
	Xhp = DataFrame(hp1=hp, hp2=hp.^2, hp3=hp.^3)
	LinMod = Pipeline(
		FeatureSelector(features=[:hp1]), 
		LR()
	)
end

# ╔═╡ 0626d7af-d2aa-45ce-a74b-45bd98aceb2d
begin
	lr1 = machine(LinMod, Xhp, y)
	fit!(lr1, rows=train)
	
	LinMod.feature_selector.features = [:hp1, :hp2]
	lr2 = machine(LinMod, Xhp, y)
	fit!(lr2, rows=train)
	
	LinMod.feature_selector.features = [:hp1, :hp2, :hp3]
	lr3 = machine(LinMod, Xhp, y)
	fit!(lr3, rows=train)
end

# ╔═╡ 37b66ef7-f28d-467c-b3ca-05577f555c67
begin
	get_mse(lr) = rms(MLJ.predict(lr, rows=test), y[test])^2

	@show get_mse(lr1)
	@show get_mse(lr2)
	@show get_mse(lr3)
end

# ╔═╡ 16774bf9-57e8-4424-8616-7ead2ac8eaf3
begin
	hpn = xx.Horsepower
	Xnew = DataFrame(hp1=hpn, hp2=hpn.^2, hp3=hpn.^3)
	yy1 = MLJ.predict(lr1, Xnew)
	yy2 = MLJ.predict(lr2, Xnew)
	yy3 = MLJ.predict(lr3, Xnew)

	plot(X.Horsepower, y, seriestype=:scatter, label=false, size=(800, 600))
	plot!(xx.Horsepower, yy1, label="Order 1", linewidth=3, color=:orange)
	plot!(xx.Horsepower, yy2, label="Order 2", linewidth=3, color=:green)
	plot!(xx.Horsepower, yy3, label="Order 3", linewidth=3, color=:red)

	xlabel!("Horsepower")
	ylabel!("MPG")
end

# ╔═╡ c7eccbbd-c22e-4419-bd0b-bbe008bc258a
begin
	Xhp_fold = DataFrame([hp.^i for i in 1:10], :auto)

	cases = [[Symbol("x$j") for j in 1:i] for i in 1:10]
	r = range(LinMod, :(feature_selector.features), values=cases)

	tm = TunedModel(model=LinMod, ranges=r, resampling=CV(nfolds=10), measure=rms)
end

# ╔═╡ b104d6a7-c4a1-4755-a837-93530675019c
begin
	mtm = machine(tm, Xhp_fold, y)
	fit!(mtm)
	rep = report(mtm)
	res = rep.plotting

	@show round.(res.measurements.^2, digits=2)
	@show argmin(res.measurements)
end

# ╔═╡ ed29dfd3-2686-46ea-913a-8fc2bc97e3ab
begin
	Xnew_fold = DataFrame([hpn.^i for i in 1:10], :auto)
	yy5 = MLJ.predict(mtm, Xnew_fold)

	plot(X.Horsepower, y, seriestype=:scatter, legend=false, size=(800, 600))
	plot!(xx.Horsepower, yy5, color=:orange, linewidth=4, legend=false)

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
# ╠═20512bbe-5429-464d-b334-3e1cd8cff29c
# ╠═0626d7af-d2aa-45ce-a74b-45bd98aceb2d
# ╠═37b66ef7-f28d-467c-b3ca-05577f555c67
# ╠═16774bf9-57e8-4424-8616-7ead2ac8eaf3
# ╠═c7eccbbd-c22e-4419-bd0b-bbe008bc258a
# ╠═b104d6a7-c4a1-4755-a837-93530675019c
# ╠═ed29dfd3-2686-46ea-913a-8fc2bc97e3ab
