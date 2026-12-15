### A Pluto.jl notebook ###
# v1.1.1

using Markdown
using InteractiveUtils

# ╔═╡ ad3fd1bb-0579-45ae-a7fe-a5965df436af
begin
	using Pkg
	Pkg.activate("../") 
end

# ╔═╡ 4ab544e8-6595-4667-abf2-90b592ca1dfb
begin
	using MLJ
	using PrettyPrinting
end

# ╔═╡ f92c2317-f29e-473f-b99c-4b0e97b426dd
using Plots

# ╔═╡ 9f06a36e-f87f-11f1-b0b7-179af5b30f18
begin
	X = (x1=rand(100), x2=rand(100), x3=rand(100))
	y = 2X.x1 - X.x2 + 0.05 * randn(100)
end

# ╔═╡ 95142af9-108f-45e5-a802-17c87f48c2ca
DecisionTreeRegressor = @load DecisionTreeRegressor pkg=DecisionTree

# ╔═╡ 503d1f9f-473c-427d-ae5c-f011d30caf82
forest = EnsembleModel(model=DecisionTreeRegressor())

# ╔═╡ dca47b0c-75b3-4323-bf01-ee62c70b5f64
params(forest) |> pprint

# ╔═╡ 8eac79e3-028f-4b0b-a496-8d07f47fc7e1
begin
	r1 = range(forest, :(model.n_subfeatures), lower=1, upper=3)
	r2 = range(forest, :bagging_fraction, lower=0.4, upper=1.0)
	tm = TunedModel(model=forest, tuning=Grid(resolution=12), 
				   resampling=CV(nfolds=6), ranges=[r1, r2], measure=rms)
	m = machine(tm, X, y)
	fit!(m)
	r = report(m)
end

# ╔═╡ 9055a19d-27aa-4adb-9972-8d6fdd38f1af
r.best_history_entry.measurement[1]

# ╔═╡ 295a4cb0-7fd1-4dcb-9c11-53bdb96cfffd
plot(m)

# ╔═╡ Cell order:
# ╠═ad3fd1bb-0579-45ae-a7fe-a5965df436af
# ╠═9f06a36e-f87f-11f1-b0b7-179af5b30f18
# ╠═4ab544e8-6595-4667-abf2-90b592ca1dfb
# ╠═95142af9-108f-45e5-a802-17c87f48c2ca
# ╠═503d1f9f-473c-427d-ae5c-f011d30caf82
# ╠═dca47b0c-75b3-4323-bf01-ee62c70b5f64
# ╠═8eac79e3-028f-4b0b-a496-8d07f47fc7e1
# ╠═9055a19d-27aa-4adb-9972-8d6fdd38f1af
# ╠═f92c2317-f29e-473f-b99c-4b0e97b426dd
# ╠═295a4cb0-7fd1-4dcb-9c11-53bdb96cfffd
