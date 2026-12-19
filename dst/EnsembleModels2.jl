### A Pluto.jl notebook ###
# v1.1.1

using Markdown
using InteractiveUtils

# ╔═╡ b8214a8e-faaa-11f1-a3bd-31aabc432a57
begin
	using Pkg
	Pkg.activate("../") 
end

# ╔═╡ 6f46824c-4c05-4aec-9ceb-229a30608b93
begin
	using MLJ
	using PrettyPrinting
	using StableRNGs
	import DataFrames: DataFrame, describe
end

# ╔═╡ 61f71963-8f8c-424d-8a2b-2e210690c5fb
using Plots

# ╔═╡ 2684ad0c-c6a7-4903-bdd5-ad5367dce0f0
begin
	X, y = @load_boston
	sch = schema(X)
	p = length(sch.names)
	describe(y)
end

# ╔═╡ 4a712a21-0bb6-46fc-bcb2-8064c790b543
DecisionTreeRegressor = @load DecisionTreeRegressor pkg=DecisionTree

# ╔═╡ 639ca3d5-9818-4415-b501-59a19e0953e7
begin
	tree = machine(DecisionTreeRegressor(), X, y)
	_e = evaluate!(
		tree, resampling=Holdout(fraction_train=0.8), 
		measure=[rms, rmslp1]
	)
end

# ╔═╡ 98525c45-9f3b-4357-9ec5-0756e05466d3
begin
	forest = EnsembleModel(model=DecisionTreeRegressor())
	forest.model.n_subfeatures = 3
end

# ╔═╡ 275e0f51-c6f2-4afd-9431-6378d021261c
begin
	rng = StableRNG(5123)
	_m = machine(forest, X, y)
	_r = range(forest, :n, lower=10, upper=1000)
	curves = learning_curve(
		_m, resampling=Holdout(fraction_train=0.8, rng=rng), 
		range=_r, measure=rms
	)
end

# ╔═╡ 31312359-ca2b-46ff-b72e-7b0d5f5bb6d4
begin
	plot(
		curves.parameter_values, curves.measurements, 
		xticks = [10, 100, 250, 500, 750, 1000], 
		size=(800, 600), linewidth=2, legend=false
	)
	xlabel!("Number of trees")
	ylabel!("Root Mean Squared error")
end

# ╔═╡ a4e5e5d5-8fa6-4d82-8f7b-2f7e2f83a458
forest.n = 150

# ╔═╡ efdc4519-b1ff-475c-bb33-104b5c37debb
params(forest) |> pprint

# ╔═╡ 0ae50c8c-f08e-42f4-95c2-3c034ec3e846
begin
	r_sf = range(forest, :(model.n_subfeatures), lower=1, upper=12)
	r_bf = range(forest, :bagging_fraction, lower=0.4, upper=1.0)
end

# ╔═╡ 9fd016dc-442f-43bc-86f1-e25a4214d1e6
begin
	tuned_forest = TunedModel(
		model=forest, 
		tuning=Grid(resolution=3), 
		resampling=CV(nfolds=6, rng=StableRNG(32)), 
		ranges=[r_sf, r_bf], 
		measure=rms
	)
	m = machine(tuned_forest, X, y)
	e = evaluate!(
		m, resampling=Holdout(fraction_train=0.8), 
		measure=[rms, rmslp1]
	)
end

# ╔═╡ 9dd86709-3156-495b-82ad-e6e0b4d1180c
plot(m)

# ╔═╡ 719a4d68-cc12-4d53-8508-624ed8b98c10
begin
	y_hat = predict(m, X)
	@show rms(y_hat, y)
end

# ╔═╡ 74501582-c1d1-49cc-98aa-b16d0cb85eab


# ╔═╡ Cell order:
# ╠═b8214a8e-faaa-11f1-a3bd-31aabc432a57
# ╠═6f46824c-4c05-4aec-9ceb-229a30608b93
# ╠═2684ad0c-c6a7-4903-bdd5-ad5367dce0f0
# ╠═4a712a21-0bb6-46fc-bcb2-8064c790b543
# ╠═639ca3d5-9818-4415-b501-59a19e0953e7
# ╠═98525c45-9f3b-4357-9ec5-0756e05466d3
# ╠═275e0f51-c6f2-4afd-9431-6378d021261c
# ╠═61f71963-8f8c-424d-8a2b-2e210690c5fb
# ╠═31312359-ca2b-46ff-b72e-7b0d5f5bb6d4
# ╠═a4e5e5d5-8fa6-4d82-8f7b-2f7e2f83a458
# ╠═efdc4519-b1ff-475c-bb33-104b5c37debb
# ╠═0ae50c8c-f08e-42f4-95c2-3c034ec3e846
# ╠═9fd016dc-442f-43bc-86f1-e25a4214d1e6
# ╠═9dd86709-3156-495b-82ad-e6e0b4d1180c
# ╠═719a4d68-cc12-4d53-8508-624ed8b98c10
# ╠═74501582-c1d1-49cc-98aa-b16d0cb85eab
