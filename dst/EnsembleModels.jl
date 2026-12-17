### A Pluto.jl notebook ###
# v1.1.1

using Markdown
using InteractiveUtils

# ╔═╡ 907e21b8-f948-11f1-ab45-abe47fb42bea
begin
	using Pkg
	Pkg.activate("../") 
end

# ╔═╡ 70d2ac37-293c-45b2-9ff8-7374876b86ff
begin
	using MLJ
	import DataFrames: DataFrame
	using StableRNGs
end

# ╔═╡ 7c1a9a3c-d821-448b-94fe-e902c0fcce36
using Plots

# ╔═╡ 9d4a5677-4e37-4b8b-9fcb-d91f7f78445e
begin
	rng = StableRNG(512)
	Xraw = rand(rng, 300, 3)
	y = exp.(Xraw[:,1] - Xraw[:,2] - 2Xraw[:,3] + 0.1*rand(rng, 300))
	X = DataFrame(Xraw, :auto)
	train, test = partition(eachindex(y), 0.7)
end

# ╔═╡ b354b979-47af-4ae8-a55d-fe619b8c242d
begin
	KNNRegressor = @load KNNRegressor
	knn_model = KNNRegressor(K=10)
end

# ╔═╡ 05307f89-a79b-4f07-86b7-5367212886db
knn_model

# ╔═╡ 1ce2dec9-1b10-4bc3-ae32-de3617b3eb60
knn = machine(knn_model, X, y)

# ╔═╡ 4f7b2976-5de5-4c2e-a5b2-ab9d29ce504b
begin
	fit!(knn, rows=train)
	y_hat = predict(knn, X[test, :])
	l2(y_hat, y[test])
end

# ╔═╡ c0e39e74-33dc-4009-a7d4-2327492e4374
evaluate(
	knn_model, 
	X, 
	y;
	resampling=Holdout(fraction_train=0.7, rng=StableRNG(666)),
	measure=rms,
)

# ╔═╡ 790b0ce5-6738-4df4-85df-adfca7a97735
ensemble_model = EnsembleModel(model=knn_model, n=20)

# ╔═╡ 92a807f1-7e02-49aa-be30-72a678a0c580
estimates = evaluate(ensemble_model, X, y, resampling=CV())

# ╔═╡ 95e60b27-7772-45f9-ba40-cd76070c72f3
begin
	@show estimates.measurement[1]
	@show mean(estimates.per_fold[1])
end

# ╔═╡ 333ac38b-7fcf-464d-b161-d05b0907b032
ensemble_model

# ╔═╡ fbc81d94-f624-440f-8b6d-786e1cb023bf
B_range = range(
	ensemble_model, 
	:bagging_fraction, 
	lower=0.5, 
	upper=1.0
)

# ╔═╡ 5c0ee779-3ed6-4968-a0db-203afb89865a
K_range = range(
	ensemble_model, 
	:(model.K), 
	lower=1, 
	upper=20
)

# ╔═╡ 984e9a38-f159-4b8e-8404-4813490ea821
tm = TunedModel(
	model=ensemble_model, 
	tuning=Grid(resolution=10), 
	resampling=Holdout(fraction_train=0.8, rng=StableRNG(42)), 
	ranges=[B_range, K_range]
)

# ╔═╡ cc52ee97-2054-4953-a21b-08a07ccc6835
tuned_ensemble = machine(tm, X, y)

# ╔═╡ f6100bc6-5b14-4c49-b8c1-4b6b8090651b
fit!(tuned_ensemble, rows=train)

# ╔═╡ 15d45757-2bf0-4c4a-a762-ce23b84ddadd
begin
	best_ensemble = fitted_params(tuned_ensemble).best_model
	@show best_ensemble.model.K
	@show best_ensemble.bagging_fraction
end

# ╔═╡ 81e03320-cff9-4255-a201-7865ea2f842b
begin
	r = report(tuned_ensemble)
	keys(r)
end

# ╔═╡ 07ac105b-aa77-4504-828a-7f084e2eca86
r.plotting

# ╔═╡ 27f6fdc9-56df-4fbc-8eed-eeb10bd372a9
plot(tuned_ensemble)

# ╔═╡ c332c141-643e-408d-97a2-2dfff09ca553


# ╔═╡ Cell order:
# ╠═907e21b8-f948-11f1-ab45-abe47fb42bea
# ╠═70d2ac37-293c-45b2-9ff8-7374876b86ff
# ╠═9d4a5677-4e37-4b8b-9fcb-d91f7f78445e
# ╠═b354b979-47af-4ae8-a55d-fe619b8c242d
# ╠═05307f89-a79b-4f07-86b7-5367212886db
# ╠═1ce2dec9-1b10-4bc3-ae32-de3617b3eb60
# ╠═4f7b2976-5de5-4c2e-a5b2-ab9d29ce504b
# ╠═c0e39e74-33dc-4009-a7d4-2327492e4374
# ╠═790b0ce5-6738-4df4-85df-adfca7a97735
# ╠═92a807f1-7e02-49aa-be30-72a678a0c580
# ╠═95e60b27-7772-45f9-ba40-cd76070c72f3
# ╠═333ac38b-7fcf-464d-b161-d05b0907b032
# ╠═fbc81d94-f624-440f-8b6d-786e1cb023bf
# ╠═5c0ee779-3ed6-4968-a0db-203afb89865a
# ╠═984e9a38-f159-4b8e-8404-4813490ea821
# ╠═cc52ee97-2054-4953-a21b-08a07ccc6835
# ╠═f6100bc6-5b14-4c49-b8c1-4b6b8090651b
# ╠═15d45757-2bf0-4c4a-a762-ce23b84ddadd
# ╠═81e03320-cff9-4255-a201-7865ea2f842b
# ╠═07ac105b-aa77-4504-828a-7f084e2eca86
# ╠═7c1a9a3c-d821-448b-94fe-e902c0fcce36
# ╠═27f6fdc9-56df-4fbc-8eed-eeb10bd372a9
# ╠═c332c141-643e-408d-97a2-2dfff09ca553
