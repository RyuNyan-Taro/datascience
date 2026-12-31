### A Pluto.jl notebook ###
# v1.1.2

using Markdown
using InteractiveUtils

# ╔═╡ 9c03fa14-04bb-11f2-b02a-b1440d6c84b1
begin
	using Pkg
	Pkg.activate("../")
end

# ╔═╡ 8fe23b50-6edc-448c-82e7-76a1876ce153
begin
	using HTTP
	using MLJ
	using StableRNGs
	import DataFrames: DataFrame, describe
	using UrlDownload
end

# ╔═╡ 79ef0cd9-f7e0-48e2-b6f2-d7d9652ad7ca
url = "http://archive.ics.uci.edu/ml/machine-learning-databases/wine/wine.data"

# ╔═╡ 9e9d43ce-7b11-4697-bcf7-3dc41d62a6be
header = ["Class", "Alcool", "Malic acid", "Ash", "Alcalinity of ash",
          "Magnesium", "Total phenols", "Flavanoids",
          "Nonflavanoid phenols", "Proanthcyanins", "Color intensity",
          "Hue", "OD280/OD315 of diluted wines", "Proline"]

# ╔═╡ 46d0a2b7-dd6b-4fe0-a5d9-834beb46172a
data = urldownload(url, true, format=:CSV, header=header)

# ╔═╡ a1a79882-e47d-44fa-80ee-9830108282f9


# ╔═╡ Cell order:
# ╠═9c03fa14-04bb-11f2-b02a-b1440d6c84b1
# ╠═8fe23b50-6edc-448c-82e7-76a1876ce153
# ╠═79ef0cd9-f7e0-48e2-b6f2-d7d9652ad7ca
# ╠═9e9d43ce-7b11-4697-bcf7-3dc41d62a6be
# ╠═46d0a2b7-dd6b-4fe0-a5d9-834beb46172a
# ╠═a1a79882-e47d-44fa-80ee-9830108282f9
