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

# ╔═╡ 21f60337-f4af-440c-9109-bb5037f740b2
using Plots

# ╔═╡ e86fd4bb-a444-4236-9fa8-1b73bbe6aff5
data = dataset("datasets", "USArrests")

# ╔═╡ eb8e7fe6-9bd3-4161-a902-c60c614c6759
names(data)

# ╔═╡ df98e0ab-1624-41ae-8137-f7d0ed35d236
describe(data, :mean, :std)

# ╔═╡ dca39e6b-5e5d-4e2b-b29a-424b38dffcaf
begin
	X = select(data, Not(:State))
	X = coerce(X, :UrbanPop=>Continuous, :Assault=>Continuous)
end

# ╔═╡ da565116-34d3-472b-9e26-976a7a63798d
md"# PCA pipeline"

# ╔═╡ e67f6bca-bd03-4963-ad79-8374c72aaaa3
PCA = @load PCA pkg=MultivariateStats

# ╔═╡ 6780a894-4b13-412e-9ed9-3dd7e790bd44
pca_mdl = PCA(variance_ratio=1)

# ╔═╡ 174f7f69-f0bb-495c-b02d-75d70fd5d0fb
pca = machine(pca_mdl, X)

# ╔═╡ 2559cf12-0532-40a6-ab34-5425e90aad9b
fit!(pca)

# ╔═╡ 7814a914-dc95-4b5a-b49c-7765ef30efdb
pca_mdl

# ╔═╡ 3599c87c-173f-4e39-8076-771c5cb1c46b
W = MLJ.transform(pca, X)

# ╔═╡ 53af572e-506c-414c-9c35-c26190c9adb6
schema(W).names

# ╔═╡ 9d1d8262-6763-42a9-b17e-d71fb6d5a1de
r = report(pca)

# ╔═╡ 64f8905c-3415-40c3-95f4-6eebf78bee32
plot(cumsum(r.principalvars ./ r.tvar))

# ╔═╡ 795ec3e9-e886-4d4b-bda8-4581ebdc2efc


# ╔═╡ Cell order:
# ╠═f9480c92-ff6d-11f1-b7b6-7578f9ae8d57
# ╠═4dcad5e3-1a61-49c4-b249-091581011de3
# ╠═e86fd4bb-a444-4236-9fa8-1b73bbe6aff5
# ╠═eb8e7fe6-9bd3-4161-a902-c60c614c6759
# ╠═df98e0ab-1624-41ae-8137-f7d0ed35d236
# ╠═dca39e6b-5e5d-4e2b-b29a-424b38dffcaf
# ╟─da565116-34d3-472b-9e26-976a7a63798d
# ╠═e67f6bca-bd03-4963-ad79-8374c72aaaa3
# ╠═6780a894-4b13-412e-9ed9-3dd7e790bd44
# ╠═174f7f69-f0bb-495c-b02d-75d70fd5d0fb
# ╠═2559cf12-0532-40a6-ab34-5425e90aad9b
# ╠═7814a914-dc95-4b5a-b49c-7765ef30efdb
# ╠═3599c87c-173f-4e39-8076-771c5cb1c46b
# ╠═53af572e-506c-414c-9c35-c26190c9adb6
# ╠═9d1d8262-6763-42a9-b17e-d71fb6d5a1de
# ╠═21f60337-f4af-440c-9109-bb5037f740b2
# ╠═64f8905c-3415-40c3-95f4-6eebf78bee32
# ╠═795ec3e9-e886-4d4b-bda8-4581ebdc2efc
