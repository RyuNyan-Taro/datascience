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
