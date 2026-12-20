### A Pluto.jl notebook ###
# v1.1.1

using Markdown
using InteractiveUtils

# ╔═╡ aa1b58dc-fc72-11f1-bbec-f5fd0a3941ca
begin
	using Pkg
	Pkg.activate("../")
end

# ╔═╡ ca40e2b8-45f7-43fe-a4f3-3ced40c6f194
begin
	using MLJ
	import RDatasets: dataset
	import DataFrames: DataFrame, describe, select, Not
	import StatsBase: countmap, cor, var
	using PrettyPrinting
end

# ╔═╡ 68f1fdfd-4638-48ed-976d-00b217a4cac2
using Plots

# ╔═╡ 197feff5-4aa7-4a82-a458-29c9cb9080f1
smarket = dataset("ISLR", "Smarket")

# ╔═╡ cc3882ac-5202-4b1b-816c-2d3fdf56f867
begin
	@show size(smarket)
	@show names(smarket)
end

# ╔═╡ 29c3e3b7-a6d5-4907-8a7b-fb24aa9154b0
begin
	r3(x) = round(x, sigdigits=3)
	r3(pi)
end

# ╔═╡ 025427c6-f4be-40d4-9124-0db7f6334296
describe(smarket, :mean, :std, :eltype)

# ╔═╡ 88f7746f-7010-4dec-9670-b56ec0ae83de
begin
	y = smarket.Direction
	X = select(smarket, Not(:Direction))
end

# ╔═╡ 6a2a199c-b9df-4e25-8fc7-942bb1dcdc39
begin
	cm = X |> Matrix |> cor
	round.(cm, sigdigits=1)
end

# ╔═╡ 054210e5-61a9-44e2-b370-c8c263963ade
begin
	plot(X.Volume, size=(800, 600), linewidth=2, legend=false)
	xlabel!("Tick number")
	ylabel!("Volume")
end

# ╔═╡ a218b21b-dd05-4a9d-b682-be3250b9d14a


# ╔═╡ Cell order:
# ╠═aa1b58dc-fc72-11f1-bbec-f5fd0a3941ca
# ╠═ca40e2b8-45f7-43fe-a4f3-3ced40c6f194
# ╠═197feff5-4aa7-4a82-a458-29c9cb9080f1
# ╠═cc3882ac-5202-4b1b-816c-2d3fdf56f867
# ╠═29c3e3b7-a6d5-4907-8a7b-fb24aa9154b0
# ╠═025427c6-f4be-40d4-9124-0db7f6334296
# ╠═88f7746f-7010-4dec-9670-b56ec0ae83de
# ╠═6a2a199c-b9df-4e25-8fc7-942bb1dcdc39
# ╠═68f1fdfd-4638-48ed-976d-00b217a4cac2
# ╠═054210e5-61a9-44e2-b370-c8c263963ade
# ╠═a218b21b-dd05-4a9d-b682-be3250b9d14a
