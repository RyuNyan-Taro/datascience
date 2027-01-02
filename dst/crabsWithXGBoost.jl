### A Pluto.jl notebook ###
# v1.1.2

using Markdown
using InteractiveUtils

# ╔═╡ 3070cbdc-0662-11f2-ae61-093e1abe17f3
begin
	using Pkg
	Pkg.activate("../")
end

# ╔═╡ fd30dbbb-85cb-4a02-a2f4-3c925c125aa2
begin
	using MLJ
	using StatsBase
	using Random
	using Plots
	import DataFrames
	import StableRNGs.StableRNG
end

# ╔═╡ d13fb8b3-90b5-400a-8223-6acebd45e142
begin
	X, y = @load_crabs
	X = DataFrames.DataFrame(X)
end

# ╔═╡ c16214aa-65a6-489a-8d40-ed79900af269
begin
	@show size(X)
	@show y[1:3]
	first(X, 3)
end

# ╔═╡ eca37672-6250-4fe8-9139-7380decb0a9b
schema(X)

# ╔═╡ 77869061-bff0-4d78-b352-3872950ff8b9
levels(y)

# ╔═╡ 1dfeca02-e7eb-469c-815b-d4ea70c5be5f
train, test = partition(collect(eachindex(y)), 0.70, rng=StableRNG(123))

# ╔═╡ b3f81dbb-c43d-4262-b2b1-2acea5f6b0f4
XGBC = @load XGBoostClassifier

# ╔═╡ b2bdc6c9-ba57-4980-b002-f9072194def9
xgb_model = XGBC()

# ╔═╡ ecd8a482-d22a-4196-a15a-2e00ea1ed6cf
countmap(y[train])

# ╔═╡ 89e54b95-9985-444e-bc7a-8b0ddca18e3f
xgb = XGBC()

# ╔═╡ ed3cfd88-62e3-45bc-869f-5464f4e077ba
mach = machine(xgb, X, y)

# ╔═╡ c4181b04-3651-4d94-ac5e-1de835403066
r = range(xgb, :num_round, lower=50, upper=500)

# ╔═╡ f07d991f-31da-4ed2-8d3d-91de027299cf
curve = learning_curve(
	mach, 
	range=r, 
	resolution=50, 
	measure=brier_loss
)

# ╔═╡ 71e8765a-fec8-4e15-9943-c8f2bfd162d7
begin
	plot(curve.parameter_values, curve.measurements)
	xlabel!("Number of rounds", fonrsize=14)
	ylabel!("Brier loss", fontsize=14)
end

# ╔═╡ 65010ff2-6322-4df9-be60-27187d7c9118
xgb.num_round=300

# ╔═╡ 0c465d1b-8f36-4aad-b054-6b9d807673ce


# ╔═╡ Cell order:
# ╠═3070cbdc-0662-11f2-ae61-093e1abe17f3
# ╠═fd30dbbb-85cb-4a02-a2f4-3c925c125aa2
# ╠═d13fb8b3-90b5-400a-8223-6acebd45e142
# ╠═c16214aa-65a6-489a-8d40-ed79900af269
# ╠═eca37672-6250-4fe8-9139-7380decb0a9b
# ╠═77869061-bff0-4d78-b352-3872950ff8b9
# ╠═1dfeca02-e7eb-469c-815b-d4ea70c5be5f
# ╠═b3f81dbb-c43d-4262-b2b1-2acea5f6b0f4
# ╠═b2bdc6c9-ba57-4980-b002-f9072194def9
# ╠═ecd8a482-d22a-4196-a15a-2e00ea1ed6cf
# ╠═89e54b95-9985-444e-bc7a-8b0ddca18e3f
# ╠═ed3cfd88-62e3-45bc-869f-5464f4e077ba
# ╠═c4181b04-3651-4d94-ac5e-1de835403066
# ╠═f07d991f-31da-4ed2-8d3d-91de027299cf
# ╠═71e8765a-fec8-4e15-9943-c8f2bfd162d7
# ╠═65010ff2-6322-4df9-be60-27187d7c9118
# ╠═0c465d1b-8f36-4aad-b054-6b9d807673ce
