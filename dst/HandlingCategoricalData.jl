### A Pluto.jl notebook ###
# v1.1.0

using Markdown
using InteractiveUtils

# ╔═╡ 0e4c00ee-f82a-11f1-b9a0-b7324d3e1d85
using CategoricalArrays

# ╔═╡ 51bb3601-485b-415d-a07d-b8f67758a85b


# ╔═╡ 204b071c-16f1-483c-95e6-9a2b323e2d96
levels(v)

# ╔═╡ ffc558bb-0598-498f-8d1f-1d2ef0b76137
v[1] < v[2]

# ╔═╡ c7746a15-b87b-4f99-b152-5f8638c290a4
levels(v)

# ╔═╡ b63fad10-37f4-4333-a67a-ef20e367f2d8
v[1] < v[2]

# ╔═╡ 236e3ad3-f07c-4c92-9824-9271631b4e24
levels!(v, ["low", "med", "high"])

# ╔═╡ 1ae52db0-5111-4648-bbe2-b1ead6bab698
v[1] < v[2]

# ╔═╡ 3bd2c2b7-3252-4e97-8b9f-92700d9764e1
levels(v)

# ╔═╡ ef316320-5920-48d1-b235-ef93a2601f76
levels(v)

# ╔═╡ 81d78381-bef6-435f-b211-c4a55ae39134


# ╔═╡ 4cd8de60-5b19-484c-b33e-031c773f3419
# ╠═╡ disabled = true
#=╠═╡
v = categorical(["AA", "BB", "CC", "AA", "BB", "CC"])
  ╠═╡ =#

# ╔═╡ fd972bc1-1541-40f9-9712-b30252c2f38f
# ╠═╡ disabled = true
#=╠═╡
v = categorical([1, 2, 3, 1, 2, 3, 1, 2, 3], ordered=true)
  ╠═╡ =#

# ╔═╡ b5f24247-5e0d-420f-86e3-a8f4051f0a63
# ╠═╡ disabled = true
#=╠═╡
v = categorical(["high", "med", "low", "high", "med", "low"], ordered=true)
  ╠═╡ =#

# ╔═╡ 914d8542-5d83-4d84-a7d3-67800c517e0c
v = categorical(["AA", "BB", missing, "AA", "BB", "CC"])

# ╔═╡ ce2bcaf4-1e1b-4024-adfb-d3e883331e2a
begin
	_v = categorical([1, 2, 3, 1, 2, 3, 1, 2, 3])
	levels(_v)
end

# ╔═╡ bb9a77e4-628e-4cdc-b918-bd182f9b3944
# ╠═╡ disabled = true
#=╠═╡
begin
	_v = categorical([1, 2, 3, 1, 2, 3, 1, 2, 3], ordered=true)
	levels(_v)
end
  ╠═╡ =#

# ╔═╡ 00000000-0000-0000-0000-000000000001
PLUTO_PROJECT_TOML_CONTENTS = """
[deps]
CategoricalArrays = "324d7699-5711-5eae-9e2f-1d82baa6b597"

[compat]
CategoricalArrays = "~1.1.1"
"""

# ╔═╡ 00000000-0000-0000-0000-000000000002
PLUTO_MANIFEST_TOML_CONTENTS = """
# This file is machine-generated - editing it directly is not advised

julia_version = "1.13.3"
manifest_format = "2.1"
project_hash = "ef1d3557be836cfde0d80299512fe79daa4447e3"

[[deps.Artifacts]]
uuid = "56f22d72-fd6d-98f1-02f0-08ddc0907c33"
version = "1.11.0"

[[deps.CategoricalArrays]]
deps = ["Compat", "DataAPI", "Future", "Missings", "Printf", "Requires", "Statistics", "Unicode"]
git-tree-sha1 = "20ff1463035a170b25eba2ef9823bb9ad51635e4"
registries = "General"
uuid = "324d7699-5711-5eae-9e2f-1d82baa6b597"
version = "1.1.1"

    [deps.CategoricalArrays.extensions]
    CategoricalArraysArrowExt = "Arrow"
    CategoricalArraysJSONExt = "JSON"
    CategoricalArraysRecipesBaseExt = "RecipesBase"
    CategoricalArraysSentinelArraysExt = "SentinelArrays"
    CategoricalArraysStatsBaseExt = "StatsBase"
    CategoricalArraysStructTypesExt = "StructTypes"

    [deps.CategoricalArrays.weakdeps]
    Arrow = "69666777-d1a9-59fb-9406-91d4454c9d45"
    JSON = "682c06a0-de6a-54ab-a142-c8b1cf79cde6"
    RecipesBase = "3cdcf5f2-1ef4-517c-9805-6587b60abb01"
    SentinelArrays = "91c51154-3ec4-41a3-a24f-3f23e20d615c"
    StatsBase = "2913bbd2-ae8a-5f71-8c99-4fb6c76f3a91"
    StructTypes = "856f2bd8-1eba-4b0a-8007-ebc267875bd4"

[[deps.Compat]]
deps = ["TOML", "UUIDs"]
git-tree-sha1 = "9d8a54ce4b17aa5bdce0ea5c34bc5e7c340d16ad"
registries = "General"
uuid = "34da2185-b29b-5c13-b0c7-acf172513d20"
version = "4.18.1"
weakdeps = ["Dates", "LinearAlgebra"]

    [deps.Compat.extensions]
    CompatLinearAlgebraExt = "LinearAlgebra"

[[deps.CompilerSupportLibraries_jll]]
deps = ["Artifacts", "Libdl"]
uuid = "e66e0078-7015-5450-92f7-15fbd957f2ae"
version = "1.5.5+2"

[[deps.DataAPI]]
git-tree-sha1 = "abe83f3a2f1b857aac70ef8b269080af17764bbe"
registries = "General"
uuid = "9a962f9c-6df0-11e9-0e5d-c546b8b5ee8a"
version = "1.16.0"

[[deps.Dates]]
deps = ["Printf"]
uuid = "ade2ca70-3891-5945-98fb-dc099432e06a"
version = "1.11.0"

[[deps.Future]]
deps = ["Random"]
uuid = "9fa8497b-333b-5362-9e8d-4d0656e87820"
version = "1.11.0"

[[deps.Libdl]]
uuid = "8f399da3-3557-5675-b5ff-fb832c97cbdb"
version = "1.11.0"

[[deps.LinearAlgebra]]
deps = ["Libdl", "OpenBLAS_jll", "libblastrampoline_jll"]
uuid = "37e2e46d-f89d-539d-b4ee-838fcccc9c8e"
version = "1.13.0"

[[deps.Missings]]
deps = ["DataAPI"]
git-tree-sha1 = "d9d20d6eb2a3290ba5c70a1c013b45305cc39c9e"
registries = "General"
uuid = "e1d29d7a-bbdc-5cf2-9ac0-f12de2c33e28"
version = "1.2.1"

[[deps.OpenBLAS_jll]]
deps = ["Artifacts", "CompilerSupportLibraries_jll", "Libdl"]
uuid = "4536629a-c528-5b80-bd46-f80d51c5b363"
version = "0.3.30+0"

[[deps.Printf]]
deps = ["Unicode"]
uuid = "de0858da-6303-5e67-8744-51eddeeeb8d7"
version = "1.11.0"

[[deps.Random]]
deps = ["SHA"]
uuid = "9a3f8284-a2c9-5f02-9a11-845980a1fd5c"
version = "1.11.0"

[[deps.Requires]]
deps = ["UUIDs"]
git-tree-sha1 = "62389eeff14780bfe55195b7204c0d8738436d64"
registries = "General"
uuid = "ae029012-a4dd-5104-9daa-d747884805df"
version = "1.3.1"

[[deps.SHA]]
uuid = "ea8e919c-243c-51af-8825-aaa63cd721ce"
version = "1.0.0"

[[deps.Statistics]]
deps = ["LinearAlgebra"]
git-tree-sha1 = "e2b53ce13a53367e96601081e33d34746b571bad"
registries = "General"
uuid = "10745b16-79ce-11e8-11f9-7d13ad32a3b2"
version = "1.11.5"

    [deps.Statistics.extensions]
    SparseArraysExt = ["SparseArrays"]

    [deps.Statistics.weakdeps]
    SparseArrays = "2f01184e-e22b-5df5-ae63-d93ebab69eaf"

[[deps.TOML]]
deps = ["Dates"]
uuid = "fa267f1f-6049-4f14-aa54-33bafae1ed76"
version = "1.0.3"

[[deps.UUIDs]]
deps = ["Random", "SHA"]
uuid = "cf7118a7-6976-5b1a-9a39-7adc72f591a4"
version = "1.11.0"

[[deps.Unicode]]
uuid = "4ec0a83e-493e-50e2-b9ac-8f72acf5a8f5"
version = "1.11.0"

[[deps.libblastrampoline_jll]]
deps = ["Artifacts", "Libdl"]
uuid = "8e850b90-86db-534c-a0d3-1478176c7d93"
version = "5.15.0+0"

[registries.General]
url = "https://github.com/JuliaRegistries/General.git"
uuid = "23338594-aafe-5451-b93e-139f81909106"
"""

# ╔═╡ Cell order:
# ╠═0e4c00ee-f82a-11f1-b9a0-b7324d3e1d85
# ╠═4cd8de60-5b19-484c-b33e-031c773f3419
# ╠═204b071c-16f1-483c-95e6-9a2b323e2d96
# ╠═bb9a77e4-628e-4cdc-b918-bd182f9b3944
# ╠═ce2bcaf4-1e1b-4024-adfb-d3e883331e2a
# ╠═fd972bc1-1541-40f9-9712-b30252c2f38f
# ╠═ffc558bb-0598-498f-8d1f-1d2ef0b76137
# ╠═b5f24247-5e0d-420f-86e3-a8f4051f0a63
# ╠═51bb3601-485b-415d-a07d-b8f67758a85b
# ╠═c7746a15-b87b-4f99-b152-5f8638c290a4
# ╠═b63fad10-37f4-4333-a67a-ef20e367f2d8
# ╠═236e3ad3-f07c-4c92-9824-9271631b4e24
# ╠═1ae52db0-5111-4648-bbe2-b1ead6bab698
# ╠═3bd2c2b7-3252-4e97-8b9f-92700d9764e1
# ╠═914d8542-5d83-4d84-a7d3-67800c517e0c
# ╠═ef316320-5920-48d1-b235-ef93a2601f76
# ╠═81d78381-bef6-435f-b211-c4a55ae39134
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
