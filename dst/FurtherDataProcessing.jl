### A Pluto.jl notebook ###
# v1.1.0

using Markdown
using InteractiveUtils

# ╔═╡ 64aefe69-fc7b-466f-8e18-d7dd649993c6
begin
    import Pkg
    Pkg.activate(mktempdir()) # 一時的なクリーン環境を作成
    Pkg.add("CSV")
    using CSV
end

# ╔═╡ 8ef4cb12-f83a-11f1-9e56-93a35e4813de
begin
	import MLJ: schema, std, mean, median, coerce, coerce!, scitype
	using DataFrames
	using UrlDownload
end

# ╔═╡ dc8f4c10-6e02-4a38-93f7-7411c04bf0be
begin
	raw_data = urldownload("https://github.com/tlienart/DataScienceTutorialsData.jl/blob/master/data/wri_global_power_plant_db_be_022020.csv?raw=true")
	data = DataFrame(raw_data)
end

# ╔═╡ a6f8944a-6f3c-408f-bc91-970e9b53e4f0
schema(data)

# ╔═╡ Cell order:
# ╠═8ef4cb12-f83a-11f1-9e56-93a35e4813de
# ╠═64aefe69-fc7b-466f-8e18-d7dd649993c6
# ╠═dc8f4c10-6e02-4a38-93f7-7411c04bf0be
# ╠═a6f8944a-6f3c-408f-bc91-970e9b53e4f0
