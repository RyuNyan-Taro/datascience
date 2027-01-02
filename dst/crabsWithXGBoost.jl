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


# ╔═╡ Cell order:
# ╠═3070cbdc-0662-11f2-ae61-093e1abe17f3
# ╠═fd30dbbb-85cb-4a02-a2f4-3c925c125aa2
# ╠═d13fb8b3-90b5-400a-8223-6acebd45e142
# ╠═c16214aa-65a6-489a-8d40-ed79900af269
# ╠═eca37672-6250-4fe8-9139-7380decb0a9b
# ╠═77869061-bff0-4d78-b352-3872950ff8b9
# ╠═1dfeca02-e7eb-469c-815b-d4ea70c5be5f
