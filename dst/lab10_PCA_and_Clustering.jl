### A Pluto.jl notebook ###
# v1.1.2

using Markdown
using InteractiveUtils

# ╔═╡ f9480c92-ff6d-11f1-b7b6-7578f9ae8d57
begin
	using Pkg
	Pkg.activate("../")
end

# ╔═╡ 4dcad5e3-1a61-49c4-b249-091581011de3
begin
	using MLJ
	import RDatasets: dataset
	import DataFrames: DataFrame, select, Not, describe
	using Random
end

# ╔═╡ e86fd4bb-a444-4236-9fa8-1b73bbe6aff5
data = dataset("datasets", "USArrests")

# ╔═╡ eb8e7fe6-9bd3-4161-a902-c60c614c6759
names(data)

# ╔═╡ df98e0ab-1624-41ae-8137-f7d0ed35d236


# ╔═╡ Cell order:
# ╠═f9480c92-ff6d-11f1-b7b6-7578f9ae8d57
# ╠═4dcad5e3-1a61-49c4-b249-091581011de3
# ╠═e86fd4bb-a444-4236-9fa8-1b73bbe6aff5
# ╠═eb8e7fe6-9bd3-4161-a902-c60c614c6759
# ╠═df98e0ab-1624-41ae-8137-f7d0ed35d236
