### A Pluto.jl notebook ###
# v1.1.1

using Markdown
using InteractiveUtils

# ╔═╡ 31d5d362-f845-11f1-9cf9-b33cbeea9b1d
begin
	using Pkg
	Pkg.activate("../") 
end

# ╔═╡ 246c0c2b-887b-4942-9c61-9478454aacb2
begin
	using MLJ
	import Statistics
	using PrettyPrinting
	using StableRNGs
end

# ╔═╡ 1fa8d7af-0954-430e-b098-19d4508a8d15
X, y = @load_iris

# ╔═╡ cb57a40f-6b27-440a-8313-01eb98cc8684
DecisionTreeClassifier = @load DecisionTreeClassifier pkg=DecisionTree

# ╔═╡ 8afefcfd-69a6-457b-8b4d-657533224c95
tree_model = DecisionTreeClassifier()

# ╔═╡ b8c8a65f-6b42-4d57-9fbe-2e648a7f37a1
tree = machine(tree_model, X, y)

# ╔═╡ 59093aec-e566-48c0-bcdf-4ddd6c0a44cf
begin
	rng = StableRNG(566)
	train, test = partition(eachindex(y), 0.7, shuffle=true, rng=rng)
	test[1:3]
end

# ╔═╡ 077dfc32-1b8b-4bd6-b2ea-0cf4545a8d1f
fit!(tree, rows=train)

# ╔═╡ a505a7bc-0b54-45df-9aca-1338b6882f9f
fitted_params(tree) |> pprint

# ╔═╡ 4e171f70-24a7-441b-9daf-5b627284c979
y_hat = predict(tree, rows=test)

# ╔═╡ c3f403f6-a2a5-4b2b-ad12-26e4a8ee06d3
@show y_hat[1]

# ╔═╡ 5a44edb7-af6b-420c-ab7b-8798b3f3e59c
begin
	y_bar = predict_mode(tree, rows=test)
	@show y_bar[1]
	@show mode(y_hat[1])
end

# ╔═╡ 2c896eae-e72d-48d7-a158-4e1a08ca8411
begin
	mce = cross_entropy(y_hat, y[test])
	round(mce, digits=4)
end

# ╔═╡ 85866ed4-1369-4d05-af2c-c8823e8e90dc
begin
	v = [1, 2, 3, 4]
	stand_model = UnivariateStandardizer()
	stand = machine(stand_model, v)
end

# ╔═╡ 575d0bf5-f1f1-48f0-9a7e-703b15b9b210
begin
	fit!(stand)
	w = transform(stand, v)
	@show round.(w, digits=2)
	@show mean(w)
	@show std(w)
end

# ╔═╡ bc808c99-3f44-4ed7-8da7-f3621e273233
begin
	vv = inverse_transform(stand, w)
	sum(abs.(vv .- v))
end

# ╔═╡ 4a9d7b7a-42d2-47d1-b01b-cafdcefe959d


# ╔═╡ Cell order:
# ╠═31d5d362-f845-11f1-9cf9-b33cbeea9b1d
# ╠═246c0c2b-887b-4942-9c61-9478454aacb2
# ╠═1fa8d7af-0954-430e-b098-19d4508a8d15
# ╠═cb57a40f-6b27-440a-8313-01eb98cc8684
# ╠═8afefcfd-69a6-457b-8b4d-657533224c95
# ╠═b8c8a65f-6b42-4d57-9fbe-2e648a7f37a1
# ╠═59093aec-e566-48c0-bcdf-4ddd6c0a44cf
# ╠═077dfc32-1b8b-4bd6-b2ea-0cf4545a8d1f
# ╠═a505a7bc-0b54-45df-9aca-1338b6882f9f
# ╠═4e171f70-24a7-441b-9daf-5b627284c979
# ╠═c3f403f6-a2a5-4b2b-ad12-26e4a8ee06d3
# ╠═5a44edb7-af6b-420c-ab7b-8798b3f3e59c
# ╠═2c896eae-e72d-48d7-a158-4e1a08ca8411
# ╠═85866ed4-1369-4d05-af2c-c8823e8e90dc
# ╠═575d0bf5-f1f1-48f0-9a7e-703b15b9b210
# ╠═bc808c99-3f44-4ed7-8da7-f3621e273233
# ╠═4a9d7b7a-42d2-47d1-b01b-cafdcefe959d
