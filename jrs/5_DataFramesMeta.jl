### A Pluto.jl notebook ###
# v1.1.0

using Markdown
using InteractiveUtils

# ╔═╡ 5ee7dcc0-ef11-11f1-bc3a-9598fbf238f2
using DataFramesMeta

# ╔═╡ d6cc7656-d2d8-4cb3-b487-6155908d4134
using Statistics

# ╔═╡ af0d0494-fd41-4480-9d92-50dd663b5166
function grades_2020()
    name = ["Sally", "Bob", "Alice", "Hank"]
    grade_2020 = [1, 5, 8.5, 4]
    DataFrame(; name, grade_2020)
end

# ╔═╡ e2c2ace6-77cf-4f03-8750-1eecde38cab4
# ╠═╡ disabled = true
#=╠═╡
df = grades_2020()
  ╠═╡ =#

# ╔═╡ 4733c4e9-6c83-4c48-9f83-4d570f76f208
function grades_2021()
    name = ["Bob2", "Sally", "Hank"]
    grade_2021 = [9.5, 9.5, 6.0]
    DataFrame(; name, grade_2021)
end

# ╔═╡ 605f124e-4571-4809-8a47-3a5eeebad62d
function all_grades()
	df1 = grades_2020()
	df1 = select(df1, :name, :grade_2020 => :grade)
	df2 = grades_2021()
	df2 = select(df2, :name, :grade_2021 => :grade)
	rename_bob2(data_col) = replace.(data_col, "Bob2" => "Bob")
	df2 = transform(df2, :name => rename_bob2 => :name)
	return vcat(df1, df2)
end

# ╔═╡ 1f108197-8032-4a5b-97ca-e591db820324
df = all_grades()

# ╔═╡ 3dd9d46e-87fb-4ec7-8913-e9bb5c5c70dd
@select(df, :name)

# ╔═╡ da7b1986-9328-438b-8065-5fbda0b39533
@select df :name

# ╔═╡ d6d6bfaf-8e7d-4ac0-ae26-a88716214c91
@select df Not(:name)

# ╔═╡ d3689e87-c349-4643-8c39-4612d05fd16f
@select df $(Not(:name))

# ╔═╡ 5981cb83-bdaf-4389-b26b-0ff79747bfaa
@select df :name

# ╔═╡ d2dfa32b-4f7f-4413-b973-c2842a489492
@select df :name :grade

# ╔═╡ 6b47e5dd-8b2a-4708-9186-14b9d94ffe87
@select df $(Not(:grade))

# ╔═╡ e68e1957-ee5e-4540-bad5-01f1b36b7d65
@select df :grade_100 = :grade .* 10

# ╔═╡ 0d81b168-e141-4234-bbdc-184bba193256
@rselect df :grade_100 = :grade * 10

# ╔═╡ 31bfa8e5-99ad-4222-9458-a523196cc44c
@rtransform df :grade_100 = :grade * 10

# ╔═╡ 917eb61c-e88e-491e-90a5-75712050d83a
@rtransform df :grade_100 = :grade * 10 :grade_5 = :grade / 2

# ╔═╡ 59685adc-5e91-4a5c-b9cc-e36a11c8a796
@rtransform df begin
	:grade_100 = :grade * 10
	:grade_5 = :grade / 2
end

# ╔═╡ fd097e5e-44a4-4ea6-9439-ccdb306bbcc1
leftjoined = leftjoin(grades_2020(), grades_2021(); on=:name)

# ╔═╡ 266dc1f8-0b39-48b4-9149-26738c7af36d
@rtransform! leftjoined :grade_2021 = coalesce(:grade_2021, 5)

# ╔═╡ d6c2caa2-de70-4f61-932d-6948cdea4da8
@rtransform leftjoined :name_grades = (:grade_2020 + :grade_2021) / 2

# ╔═╡ e2d5ba63-f182-4bc2-81ed-0893ecf7463e
df

# ╔═╡ 9680c969-e77a-419a-bdf7-821ef9fc622b
@rsubset df :grade > 7

# ╔═╡ 9a56c39f-b8d6-401e-acb8-36f4c1c232a1
@subset df :grade .> mean(:grade)

# ╔═╡ f4ab8e9d-be62-458b-ad61-e18163b268e1
@rsubset df begin
	:grade > 7
	startswith(:name, "A")
end

# ╔═╡ 8884456c-5b43-4be2-a1f7-f742977dee2e
@orderby leftjoined :grade_2021

# ╔═╡ 40caeda0-cbe8-417c-9ce7-4659220fd873
@orderby leftjoined -:grade_2021

# ╔═╡ 44c86385-e703-42a2-9ab8-b3d884c09b57
@orderby leftjoined begin
	:grade_2021
	:name
end

# ╔═╡ c9434cef-10be-4826-97b9-0a7af1c5a93d
@combine leftjoined :mean_grade_2020 = mean(:grade_2020)

# ╔═╡ 60aab2bc-9f92-4493-b08e-56a2bda53382
@combine leftjoined begin
	:mean_grade_2020 = mean(:grade_2020)
	:mean_grade_2021 = mean(:grade_2021)
end

# ╔═╡ a8e0d179-8a30-4d91-97ce-c463f331a307
begin
gdf = groupby(leftjoined, :name)
@combine gdf begin
	:mean_grade_2020 = mean(:grade_2020)
	:mean_grade_2021 = mean(:grade_2021)
end
end

# ╔═╡ e79d2015-46f4-46d9-92a6-b077fe3fc0c1
@chain leftjoined begin
	groupby(:name)
	@combine :mean_grade_2020 = mean(:grade_2020)
end

# ╔═╡ 7a19c56b-fd23-42fb-b784-afbf1a350478
@chain leftjoined begin
	groupby(:name)
	@combine begin
		:mean_grade_2020 = mean(:grade_2020)
	end
end

# ╔═╡ 523587b3-7f97-4cdb-bd70-40449795aa68
@chain leftjoined begin
	@rtransform begin
		:grade_2020 = :grade_2020 * 10
		:grade_2021 = :grade_2021 * 10
	end
	groupby(:name)
	@combine begin
		:mean_grade_2020 = mean(:grade_2020)
		:mean_grade_2021 = mean(:grade_2021)
	end
	@rtransform :mean_grades = (:mean_grade_2020 + :mean_grade_2021) / 2
	@rsubset :mean_grades > 50
	@orderby -:mean_grades
end

# ╔═╡ 2b988954-00ed-47b1-b647-2a32ee52d587


# ╔═╡ 00000000-0000-0000-0000-000000000001
PLUTO_PROJECT_TOML_CONTENTS = """
[deps]
DataFramesMeta = "1313f7d8-7da2-5740-9ea0-a2ca25f37964"
Statistics = "10745b16-79ce-11e8-11f9-7d13ad32a3b2"

[compat]
DataFramesMeta = "~0.15.7"
"""

# ╔═╡ 00000000-0000-0000-0000-000000000002
PLUTO_MANIFEST_TOML_CONTENTS = """
# This file is machine-generated - editing it directly is not advised

julia_version = "1.13.3"
manifest_format = "2.1"
project_hash = "448f2aa0c976f4ea40cdfd3ef15f6319fbe942c5"

[[deps.Artifacts]]
uuid = "56f22d72-fd6d-98f1-02f0-08ddc0907c33"
version = "1.11.0"

[[deps.Base64]]
uuid = "2a0f44e3-6c83-55bd-87e4-b1978d98bd5f"
version = "1.11.0"

[[deps.Chain]]
git-tree-sha1 = "765487f32aeece2cf28aa7038e29c31060cb5a69"
registries = "General"
uuid = "8be319e6-bccf-4806-a6f7-6fae938471bc"
version = "1.0.0"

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

[[deps.Crayons]]
git-tree-sha1 = "54b76cbb40d9a0f5368c880725b2f141da77c94f"
registries = "General"
uuid = "a8cc5b0e-0ffa-5ad4-8c14-923d3ee1735f"
version = "4.2.0"

[[deps.DataAPI]]
git-tree-sha1 = "abe83f3a2f1b857aac70ef8b269080af17764bbe"
registries = "General"
uuid = "9a962f9c-6df0-11e9-0e5d-c546b8b5ee8a"
version = "1.16.0"

[[deps.DataFrames]]
deps = ["Compat", "DataAPI", "DataStructures", "Future", "InlineStrings", "InvertedIndices", "IteratorInterfaceExtensions", "LinearAlgebra", "Markdown", "Missings", "PooledArrays", "PrecompileTools", "PrettyTables", "Printf", "Random", "Reexport", "SentinelArrays", "SortingAlgorithms", "Statistics", "TableTraits", "Tables", "Unicode"]
git-tree-sha1 = "fd798b61b03b15dda0715aac807885397e6ded88"
registries = "General"
uuid = "a93c6f00-e57d-5684-b7b6-d8193f3e46c0"
version = "1.8.3"

[[deps.DataFramesMeta]]
deps = ["Chain", "DataFrames", "MacroTools", "OrderedCollections", "PrettyTables", "Reexport", "TableMetadataTools"]
git-tree-sha1 = "b03a6319eae2e516ca2549befe6cf59443979a64"
registries = "General"
uuid = "1313f7d8-7da2-5740-9ea0-a2ca25f37964"
version = "0.15.7"

[[deps.DataStructures]]
deps = ["OrderedCollections"]
git-tree-sha1 = "50fc132ca085b05b7e09fe54447adc179c96df41"
registries = "General"
uuid = "864edb3b-99cc-5e75-8d2d-829cb0a9cfe8"
version = "0.19.7"

[[deps.DataValueInterfaces]]
git-tree-sha1 = "bfc1187b79289637fa0ef6d4436ebdfe6905cbd6"
registries = "General"
uuid = "e2d170a0-9d28-54be-80f0-106bbe20a464"
version = "1.0.0"

[[deps.Dates]]
deps = ["Printf"]
uuid = "ade2ca70-3891-5945-98fb-dc099432e06a"
version = "1.11.0"

[[deps.FileWatching]]
uuid = "7b1f6079-737a-58dc-b8bc-7a2ca5c1b5ee"
version = "1.11.0"

[[deps.Future]]
deps = ["Random"]
uuid = "9fa8497b-333b-5362-9e8d-4d0656e87820"
version = "1.11.0"

[[deps.InlineStrings]]
git-tree-sha1 = "6e0a59a838f58259f49474e913e39c23e8ca1366"
registries = "General"
uuid = "842dd82b-1e85-43dc-bf29-5d0ee9dffc48"
version = "2.0.1"

    [deps.InlineStrings.extensions]
    ArrowTypesExt = "ArrowTypes"
    ParsersExt = "Parsers"
    SerializationExt = "Serialization"

    [deps.InlineStrings.weakdeps]
    ArrowTypes = "31f734f8-188a-4ce0-8406-c8a06bd891cd"
    Parsers = "69de0a69-1ddd-5017-9359-2bf0b02dc9f0"
    Serialization = "9e88b42a-f829-5b0c-bbe9-9e923198166b"

[[deps.InteractiveUtils]]
deps = ["Markdown"]
uuid = "b77e0a4c-d291-57a0-90e8-8db25a27a240"
version = "1.11.0"

[[deps.InvertedIndices]]
git-tree-sha1 = "6da3c4316095de0f5ee2ebd875df8721e7e0bdbe"
registries = "General"
uuid = "41ab1584-1d38-5bbf-9106-f11c6c58b48f"
version = "1.3.1"

[[deps.IteratorInterfaceExtensions]]
git-tree-sha1 = "a3f24677c21f5bbe9d2a714f95dcd58337fb2856"
registries = "General"
uuid = "82899510-4779-5014-852e-03e436cf321d"
version = "1.0.0"

[[deps.JuliaSyntaxHighlighting]]
deps = ["StyledStrings"]
uuid = "ac6e5ff7-fb65-4e79-a425-ec3bc9c03011"
version = "1.12.0"

[[deps.LaTeXStrings]]
git-tree-sha1 = "f88f3ccef05a6a72a0cf0ed417c8fd68530f4ab2"
registries = "General"
uuid = "b964fa9f-0449-5b57-a5c2-d3ea65f4040f"
version = "1.4.1"

[[deps.Libdl]]
uuid = "8f399da3-3557-5675-b5ff-fb832c97cbdb"
version = "1.11.0"

[[deps.LinearAlgebra]]
deps = ["Libdl", "OpenBLAS_jll", "libblastrampoline_jll"]
uuid = "37e2e46d-f89d-539d-b4ee-838fcccc9c8e"
version = "1.13.0"

[[deps.MacroTools]]
git-tree-sha1 = "1e0228a030642014fe5cfe68c2c0a818f9e3f522"
registries = "General"
uuid = "1914dd2f-81c6-5fcd-8719-6d5c9610ff09"
version = "0.5.16"

[[deps.Markdown]]
deps = ["Base64", "JuliaSyntaxHighlighting", "StyledStrings"]
uuid = "d6f4376e-aef5-505a-96c1-9c027394607a"
version = "1.11.0"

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

[[deps.OrderedCollections]]
git-tree-sha1 = "b079a6affebde167dad8ffe0d670b53917fbcb68"
registries = "General"
uuid = "bac558e1-5e72-5ebc-8fee-abe8a469f55d"
version = "2.0.3"

[[deps.PooledArrays]]
deps = ["DataAPI", "Future"]
git-tree-sha1 = "36d8b4b899628fb92c2749eb488d884a926614d3"
registries = "General"
uuid = "2dfb63ee-cc39-5dd5-95bd-886bf059d720"
version = "1.4.3"

[[deps.PrecompileTools]]
deps = ["Preferences"]
git-tree-sha1 = "1e697ad6f68af89cd3651bbe9b4a7b5d800adf5a"
registries = "General"
uuid = "aea7be01-6a6a-4083-8856-8a6e6704d82a"
version = "1.4.0"

[[deps.Preferences]]
deps = ["TOML"]
git-tree-sha1 = "aef1987d90dcc2e2cbd919ad10b2d25bcce4f418"
registries = "General"
uuid = "21216c6a-2e73-6563-6e65-726566657250"
version = "1.6.1"

[[deps.PrettyTables]]
deps = ["Crayons", "LaTeXStrings", "Markdown", "PrecompileTools", "Printf", "REPL", "Reexport", "StringManipulation", "StyledStrings", "Tables"]
git-tree-sha1 = "eeac4c9337f876c3c32b8da732141953567f57c9"
registries = "General"
uuid = "08abe8d2-0d0c-5749-adfa-8a2ac140af0d"
version = "3.5.1"

    [deps.PrettyTables.extensions]
    PrettyTablesExcelExt = "XLSX"
    PrettyTablesTypstryExt = "Typstry"
    PrettyTablesWriteDocxExt = "WriteDocx"

    [deps.PrettyTables.weakdeps]
    Typstry = "f0ed7684-a786-439e-b1e3-3b82803b501e"
    WriteDocx = "d049ceea-54ee-41d7-a26f-ba29db3b6599"
    XLSX = "fdbf4ff8-1666-58a4-91e7-1b58723a45e0"

[[deps.Printf]]
deps = ["Unicode"]
uuid = "de0858da-6303-5e67-8744-51eddeeeb8d7"
version = "1.11.0"

[[deps.REPL]]
deps = ["Base64", "Dates", "FileWatching", "InteractiveUtils", "JuliaSyntaxHighlighting", "Markdown", "Sockets", "StyledStrings", "Unicode"]
uuid = "3fa0cd96-eef1-5676-8a61-b3b8758bbffb"
version = "1.11.0"

[[deps.Random]]
deps = ["SHA"]
uuid = "9a3f8284-a2c9-5f02-9a11-845980a1fd5c"
version = "1.11.0"

[[deps.Reexport]]
git-tree-sha1 = "45e428421666073eab6f2da5c9d310d99bb12f9b"
registries = "General"
uuid = "189a3867-3050-52da-a836-e630ba90ab69"
version = "1.2.2"

[[deps.SHA]]
uuid = "ea8e919c-243c-51af-8825-aaa63cd721ce"
version = "1.0.0"

[[deps.SentinelArrays]]
deps = ["Dates", "Random"]
git-tree-sha1 = "4910c2c2f334d74735b7a8fd02f837ead352576a"
registries = "General"
uuid = "91c51154-3ec4-41a3-a24f-3f23e20d615c"
version = "1.4.11"

[[deps.Sockets]]
uuid = "6462fe0b-24de-5631-8697-dd941f90decc"
version = "1.11.0"

[[deps.SortingAlgorithms]]
deps = ["DataStructures"]
git-tree-sha1 = "13cd91cc9be159e3f4d95b857fa2aa383b53772a"
registries = "General"
uuid = "a2af1166-a08f-5f64-846c-94a0d3cef48c"
version = "1.2.3"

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

[[deps.StringManipulation]]
deps = ["PrecompileTools", "StyledStrings"]
git-tree-sha1 = "9e3a02d73a8f0a9be04e677dbef758aab40f8bea"
registries = "General"
uuid = "892a3eda-7b42-436c-8928-eab12a02cf0e"
version = "0.6.1"

[[deps.StyledStrings]]
uuid = "f489334b-da3d-4c2e-b8f0-e476e12c162b"
version = "1.11.0"

[[deps.TOML]]
deps = ["Dates"]
uuid = "fa267f1f-6049-4f14-aa54-33bafae1ed76"
version = "1.0.3"

[[deps.TableMetadataTools]]
deps = ["DataAPI", "Dates", "TOML", "Tables", "Unitful"]
git-tree-sha1 = "c0405d3f8189bb9a9755e429c6ea2138fca7e31f"
registries = "General"
uuid = "9ce81f87-eacc-4366-bf80-b621a3098ee2"
version = "0.1.0"

[[deps.TableTraits]]
deps = ["IteratorInterfaceExtensions"]
git-tree-sha1 = "c06b2f539df1c6efa794486abfb6ed2022561a39"
registries = "General"
uuid = "3783bdb8-4a98-5b6b-af9a-565f29a5fe9c"
version = "1.0.1"

[[deps.Tables]]
deps = ["DataAPI", "DataValueInterfaces", "IteratorInterfaceExtensions", "OrderedCollections", "TableTraits"]
git-tree-sha1 = "a94d9bdda1b7bed0046cea645639ab3f62196fac"
registries = "General"
uuid = "bd369af6-aec1-5ad0-b16a-f7cc5008161c"
version = "1.14.0"

[[deps.UUIDs]]
deps = ["Random", "SHA"]
uuid = "cf7118a7-6976-5b1a-9a39-7adc72f591a4"
version = "1.11.0"

[[deps.Unicode]]
uuid = "4ec0a83e-493e-50e2-b9ac-8f72acf5a8f5"
version = "1.11.0"

[[deps.Unitful]]
deps = ["Dates", "LinearAlgebra", "Random"]
git-tree-sha1 = "1f0f9f401753701a7e4113b5056ca38d33875b55"
registries = "General"
uuid = "1986cc42-f94f-5a68-af5c-568840ba703d"
version = "1.29.0"

    [deps.Unitful.extensions]
    ConstructionBaseUnitfulExt = "ConstructionBase"
    ForwardDiffExt = "ForwardDiff"
    InverseFunctionsUnitfulExt = "InverseFunctions"
    LatexifyExt = ["Latexify", "LaTeXStrings"]
    NaNMathExt = "NaNMath"
    PrintfExt = "Printf"

    [deps.Unitful.weakdeps]
    ConstructionBase = "187b0558-2788-49d3-abe0-74a17ed4e7c9"
    ForwardDiff = "f6369f11-7733-5829-9624-2563aa707210"
    InverseFunctions = "3587e190-3f89-42d0-90ee-14403ec27112"
    LaTeXStrings = "b964fa9f-0449-5b57-a5c2-d3ea65f4040f"
    Latexify = "23fbe1c1-3f47-55db-b15f-69d7ec21a316"
    NaNMath = "77ba4419-2d1f-58cd-9bb1-8ffee604a2e3"
    Printf = "de0858da-6303-5e67-8744-51eddeeeb8d7"

[[deps.libblastrampoline_jll]]
deps = ["Artifacts", "Libdl"]
uuid = "8e850b90-86db-534c-a0d3-1478176c7d93"
version = "5.15.0+0"

[registries.General]
url = "https://github.com/JuliaRegistries/General.git"
uuid = "23338594-aafe-5451-b93e-139f81909106"
"""

# ╔═╡ Cell order:
# ╠═5ee7dcc0-ef11-11f1-bc3a-9598fbf238f2
# ╠═af0d0494-fd41-4480-9d92-50dd663b5166
# ╠═e2c2ace6-77cf-4f03-8750-1eecde38cab4
# ╠═3dd9d46e-87fb-4ec7-8913-e9bb5c5c70dd
# ╠═da7b1986-9328-438b-8065-5fbda0b39533
# ╠═d6d6bfaf-8e7d-4ac0-ae26-a88716214c91
# ╠═d3689e87-c349-4643-8c39-4612d05fd16f
# ╠═4733c4e9-6c83-4c48-9f83-4d570f76f208
# ╠═605f124e-4571-4809-8a47-3a5eeebad62d
# ╠═1f108197-8032-4a5b-97ca-e591db820324
# ╠═5981cb83-bdaf-4389-b26b-0ff79747bfaa
# ╠═d2dfa32b-4f7f-4413-b973-c2842a489492
# ╠═6b47e5dd-8b2a-4708-9186-14b9d94ffe87
# ╠═e68e1957-ee5e-4540-bad5-01f1b36b7d65
# ╠═0d81b168-e141-4234-bbdc-184bba193256
# ╠═31bfa8e5-99ad-4222-9458-a523196cc44c
# ╠═917eb61c-e88e-491e-90a5-75712050d83a
# ╠═59685adc-5e91-4a5c-b9cc-e36a11c8a796
# ╠═fd097e5e-44a4-4ea6-9439-ccdb306bbcc1
# ╠═266dc1f8-0b39-48b4-9149-26738c7af36d
# ╠═d6c2caa2-de70-4f61-932d-6948cdea4da8
# ╠═e2d5ba63-f182-4bc2-81ed-0893ecf7463e
# ╠═9680c969-e77a-419a-bdf7-821ef9fc622b
# ╠═9a56c39f-b8d6-401e-acb8-36f4c1c232a1
# ╠═f4ab8e9d-be62-458b-ad61-e18163b268e1
# ╠═8884456c-5b43-4be2-a1f7-f742977dee2e
# ╠═40caeda0-cbe8-417c-9ce7-4659220fd873
# ╠═44c86385-e703-42a2-9ab8-b3d884c09b57
# ╠═c9434cef-10be-4826-97b9-0a7af1c5a93d
# ╠═d6cc7656-d2d8-4cb3-b487-6155908d4134
# ╠═60aab2bc-9f92-4493-b08e-56a2bda53382
# ╠═a8e0d179-8a30-4d91-97ce-c463f331a307
# ╠═e79d2015-46f4-46d9-92a6-b077fe3fc0c1
# ╠═7a19c56b-fd23-42fb-b784-afbf1a350478
# ╠═523587b3-7f97-4cdb-bd70-40449795aa68
# ╠═2b988954-00ed-47b1-b647-2a32ee52d587
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
