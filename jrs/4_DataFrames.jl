### A Pluto.jl notebook ###
# v1.1.0

using Markdown
using InteractiveUtils

# ╔═╡ bdd09f6a-eb88-11f1-ae6f-a327070371a0
using CSV

# ╔═╡ 3a2ce046-95e3-4696-8a14-b0d9ffc306ce
using DataFrames

# ╔═╡ 5b2546d4-a86a-4282-a6dc-92267fd761ca
using Dates

# ╔═╡ c36e130e-17b6-4a6a-b9f6-16af426c616e
using CategoricalArrays

# ╔═╡ ce0cd5c4-3008-4272-b066-20d20b293050
using Statistics

# ╔═╡ e480f26b-c0ee-4c3e-a584-a099553510bf
using Random

# ╔═╡ 14615b54-3236-4ad7-8809-c7b9c705bf29
md"""
# 4.4 Select
"""

# ╔═╡ 96b5258c-85a7-459d-a799-e1796752465d
# ╠═╡ disabled = true
#=╠═╡

  ╠═╡ =#

# ╔═╡ 524f97c2-faaf-4318-b786-c102f6f6952e
function grades_2020()
    name = ["Sally", "Bob", "Alice", "Hank"]
    grade_2020 = [1, 5, 8.5, 4]
    DataFrame(; name, grade_2020)
end

# ╔═╡ a62a89c3-630b-4a5b-8519-4e9856333b8a
function responces()
	id = [1, 2]
    q1 = [28, 61]
    q2 = [:us, :fr]
    q3 = ["F", "B"]
    q4 = ["B", "C"]
    q5 = ["A", "E"]
    DataFrame(; id, q1, q2, q3, q4, q5)
end

# ╔═╡ e9cb8b39-01a2-4f37-9758-fdbd1fd4da73
responces()

# ╔═╡ 0afeb4de-a3cc-4137-b435-432d6d6af61a
select(responces(), :id, :q1)

# ╔═╡ 5b88404a-b96f-42be-bf91-e77e58f6ace6
select(responces(), "id", "q1", "q2")

# ╔═╡ f5170180-c46a-4bdd-8009-ae5d3f130c8d
select(responces(), r"^q")

# ╔═╡ 339c7d66-2bd3-4133-a8c5-8f94faea0f97
select(responces(), Not(:q5))

# ╔═╡ a5f82493-2b24-4f5d-a9c9-633d1c6b739a
select(responces(), Not([:q4, :q5]))

# ╔═╡ 96e09bb5-bd65-4cef-83ff-0c4ee21064ab
select(responces(), :q5, :)

# ╔═╡ f555c5aa-0556-40ee-97f8-bf5b046ebdf2
select(responces(), 1, :q5, :)

# ╔═╡ dd587538-bfd7-49cc-a7c0-bcec04c2ea7f
responces()

# ╔═╡ 5a4b3590-fc59-42d7-a833-b3f537fc8c3b
select(responces(), 1)

# ╔═╡ 053bd8c6-e90d-4a33-92ba-638c0731db07
select(responces(), 1 => "participant", :q1 => "age", :q2 => "nationality")

# ╔═╡ 3a274f16-0e27-45fe-b967-84709ec50ae0
renames = (1 => "participant", :q1 => "age", :q2 => "nationality")

# ╔═╡ 9eeac26b-6300-4fc7-b841-9d38444f75e3
typeof(renames)

# ╔═╡ 3e0e9754-dff8-47d7-9f76-7cbdf20904e5
md"""
# 4.5 Types and Categorical Data
"""

# ╔═╡ 6038b1bf-35d1-4108-83fa-519b990fea8a
function wrong_types()
	id = 1:4
	date = ["28-01-2018", "03-04-2019", "01-08-2018", "22-11-2020"]
	age = ["adolescent", "adult", "infant", "adult"]
	DataFrame(; id, date, age)
end

# ╔═╡ bd902b49-c812-4ad4-98ff-f0a801134411


# ╔═╡ 2d799284-fac8-4998-8db4-dfe324facb19
sort(wrong_types(), :date)

# ╔═╡ 832ed7b5-2dcb-4c36-bc9f-97cc284c6ed0
function fix_date_column(df::DataFrame)
	strings2dates(dates::Vector) = Date.(dates, dateformat"dd-mm-yyyy")
	dates = strings2dates(df[!, :date])
	df[!, :date] = dates
	df
end

# ╔═╡ 0d0061f5-01af-4c45-ad9c-efc57138e666
fix_date_column(wrong_types())

# ╔═╡ ca8895eb-d425-4383-9169-ca9ec24eaf1d
sort(wrong_types(), :age)

# ╔═╡ faabe76b-a423-4410-a69c-38ddb405a9cf
function fix_age_column(df::DataFrame)
	levels = ["infant", "adolescent", "adult"]
	ages = categorical(df[!, :age]; levels, ordered=true)
	df[!, :age] = ages
	df
end

# ╔═╡ 5a58f6f4-ba11-49ee-9d77-dbc9198ede96
fix_age_column(wrong_types())

# ╔═╡ 03fe536a-f597-44d8-b71e-96dfcec5a0b8
function correct_types()
	df = wrong_types()
	df = fix_date_column(df)
	df = fix_age_column(df)
	df
end

# ╔═╡ a31a92ac-f272-42d3-b727-2765b2471ac2
correct_types()

# ╔═╡ 855086ca-b203-4a80-a74c-02b4487c0b63
md"# 4.6 Join"

# ╔═╡ ae4fb8ab-20b6-463b-b405-1d2ad092825c
function grades_2021()
    name = ["Bob2", "Sally", "Hank"]
    grade_2021 = [9.5, 9.5, 6.0]
    DataFrame(; name, grade_2021)
end

# ╔═╡ 4cd2f041-e8e0-4f41-9798-4a0a5e6671d9
grades_2021()

# ╔═╡ f0827a83-cb6f-4a24-a5b5-f52de5270d24
innerjoin(grades_2020(), grades_2021(); on=:name)

# ╔═╡ fcae1086-9f6d-467d-bb1e-d544350c0d43
outerjoin(grades_2020(), grades_2021(); on=:name)

# ╔═╡ e6c482bc-6292-42d2-be46-4026478aa496
crossjoin(grades_2020(), grades_2021())

# ╔═╡ e895ef7c-8904-4c3d-941f-8ba18edadb9a
crossjoin(grades_2020(), grades_2021(); makeunique=true)

# ╔═╡ 09e15b4a-669f-4a2b-84f1-2255c578dd3e
leftjoin(grades_2020(), grades_2021(); on=:name)

# ╔═╡ 000b8c1b-468a-4aea-9d52-54d64e4cb2f8
rightjoin(grades_2020(), grades_2021(); on=:name)

# ╔═╡ 3dc153c0-6443-4530-91dc-3c6d9bc59686
semijoin(grades_2020(), grades_2021(); on=:name)

# ╔═╡ 1c283037-9585-461b-8f66-11d92027de20
antijoin(grades_2020(), grades_2021(); on=:name)

# ╔═╡ e605cbbc-a506-414e-9f1a-d02bfbfc7e57
md"# 4.7 Variable Transformations"

# ╔═╡ 7ed3b8b3-4e74-4053-a9c7-60f232363258
grades_2020()

# ╔═╡ 40e17045-f603-45fb-8b0d-d793bc7a0a0d
plus_one(grades) = grades .+ 1

# ╔═╡ 7ffec7a7-1d83-4cd7-b0fa-26f627f7db32
add_one(grades) = grades .+ 1

# ╔═╡ 03fb0bc0-af45-4cfe-a8af-96a740f05dd9
transform(grades_2020(), :grade_2020 => plus_one)

# ╔═╡ 635f1ddf-16ef-400a-bf85-f7f2d9f1358b
transform(grades_2020(), :grade_2020 => add_one)

# ╔═╡ aa07b3ee-f991-48d1-9e57-ca5f9ffe1750
transform(grades_2020(), :grade_2020 => plus_one => :grade_2020)

# ╔═╡ 47639668-b6b2-4e21-94c3-e56db564e7da
transform(grades_2020(), :grade_2020 => plus_one; renamecols=false)

# ╔═╡ 54c9508d-f174-4577-bee5-c7db2cca2a67
select(grades_2020(), :, :grade_2020 => plus_one => :grade_2020)

# ╔═╡ 3c6f1887-7d02-4778-9089-a99def569530
leftjoined = leftjoin(grades_2020(), grades_2021(); on=:name)

# ╔═╡ b9b268c8-df06-4b11-a6aa-2240121429e0
pass(A, B) = [5.5 < a || 5.5 < b for (a, b) in zip(A, B)]

# ╔═╡ 86017711-8a32-4576-9f9d-fc77f0c20aa8
transform(leftjoined, [:grade_2020, :grade_2021] => pass; renamecols=false)

# ╔═╡ 3afe9a99-2c67-4ee8-9739-258d1af15394
function only_pass()
	leftjoined = leftjoin(grades_2020(), grades_2021(); on=:name)
	pass(A, B) = [5.5 < a || 5.5 < b for (a, b) in zip(A, B)]
	leftjoined = transform(leftjoined, [:grade_2020, :grade_2021] => pass => :pass)
	passed = subset(leftjoined, :pass; skipmissing=true)
	return passed.name
end

# ╔═╡ 317a9dc4-9530-4db9-8e25-0702998b28d6
only_pass()

# ╔═╡ 179cd77f-c27e-43f1-9fb3-d72b089faea2
md"# 4.8 Groupby and Combine"

# ╔═╡ 52669c86-26fe-4bb9-a6ae-79dd15bc64c1
function all_grades()
	df1 = grades_2020()
	df1 = select(df1, :name, :grade_2020 => :grade)
	df2 = grades_2021()
	df2 = select(df2, :name, :grade_2021 => :grade)
	rename_bob2(data_col) = replace.(data_col, "Bob2" => "Bob")
	df2 = transform(df2, :name => rename_bob2 => :name)
	return vcat(df1, df2)
end

# ╔═╡ 25337d3a-812b-4837-902d-54c4bb239346
all_grades()

# ╔═╡ eec8ca8c-1765-4b79-b22d-b2545519e31c
groupby(all_grades(), :name)

# ╔═╡ 8d58d080-3a23-437f-adf8-03b6d814c3a8
begin
gdf = groupby(all_grades(), :name)
combine(gdf, :grade => mean)
end

# ╔═╡ 1a5a2f6d-4f2a-46b0-a587-f919b1453a05
begin
group = [:A, :A, :B, :B]
X = 1:4
Y = 5:8
df_1 = DataFrame(; group, X, Y)
end

# ╔═╡ 0f4938a0-83f5-43c3-a83e-da9f6e191c0a
begin
gdf_1 = groupby(df_1, :group)
combine(gdf_1, [:X, :Y] .=> mean; renamecols=false)
end

# ╔═╡ 18ed71ac-d249-4882-a1cc-f86aa3cadb82
begin
rounded_mean(data_col) = round(Int, mean(data_col))
combine(gdf_1, [:X, :Y] .=> rounded_mean; renamecols=false)
end

# ╔═╡ 2ab17c71-ea78-44a6-a24f-4567a5433202
md"# 4.9 Missing Data"

# ╔═╡ 44cd2be0-cf6e-4d68-8d7e-05088ead10df
begin
df_missing = DataFrame(;
   name=[missing, "Sally", "Alice", "Hank"],
   age=[17, missing, 20, 19], 
   grade_2020=[5.0, 1.0, missing, 4.0],
)
end

# ╔═╡ e1f3d271-a0e0-4a7d-b708-77cd33aeb058
typeof(missing)

# ╔═╡ dce0a132-620f-4b85-a5b2-621e697d0139
missing + 1

# ╔═╡ f9af6be1-43c4-4c8c-918e-60a3c3fcc194
missing - 1

# ╔═╡ 0c8d18ad-ca7e-40dc-bf83-6e822c905722
missing * 1

# ╔═╡ e65abc2e-4208-4877-9153-17b3e36a998d
1 * missing

# ╔═╡ b86aa94c-aeb9-45aa-8bd2-ed253c105167
missing / 1

# ╔═╡ df4f7587-9e34-416f-bd70-bce506f8552d
missing == 1

# ╔═╡ e4caa8a4-d0f5-4b37-8b01-027192d4a964
missing === 1

# ╔═╡ 00b02f60-bbfc-4bee-b65e-6d57550fe3a3
missing == missing

# ╔═╡ a906f4cd-ac83-4233-b820-7616860321b9
missing > 1

# ╔═╡ 15fa6e93-0344-41c6-8a7c-5e1676a37cad
ismissing(missing)

# ╔═╡ f638202f-7f25-4c94-a035-a612a298d505
ismissing(1)

# ╔═╡ 63fc449e-96dc-4765-926b-3cfa530fa1b0
dropmissing(df_missing)

# ╔═╡ d780a131-4ca5-48a0-a946-cc5d09a555b8
dropmissing(df_missing, :name)

# ╔═╡ 16010e9d-fddb-4207-9a78-f791182828f2
typeof(:name)

# ╔═╡ 09d2b974-90d9-42c0-8121-970418850e2a
dropmissing(df_missing, [:name, :age])

# ╔═╡ bb2b67ed-1802-400f-90f6-0aa35c717956
filter(:name => ismissing, df_missing)

# ╔═╡ 3b4acefa-a9f8-4a03-b9be-6068b3f66242
filter(:name => !ismissing, df_missing)

# ╔═╡ adbb45d8-9b93-4715-bffb-7f889e0578ab
!true

# ╔═╡ 197d2c00-5b2a-44c5-9271-1ea245d6c6ab
coalesce.([missing, "some value", missing], "zero")

# ╔═╡ 674562d3-ffc2-4f02-ba7b-4816477fc5b8
transform(df_missing, :name => ByRow(x -> coalesce(x, "John Doe")); renamecols=false)

# ╔═╡ 1686b624-cfba-4b3a-a505-3fae9dd834c8
combine(df_missing, :grade_2020 => mean)

# ╔═╡ 028b6e0e-57c3-4bad-89d1-4e72ae21e1e3
combine(df_missing, :grade_2020 => mean ∘ skipmissing)

# ╔═╡ b54d0794-e81f-4ceb-a210-a0cd87f6756d
md"# 4.10 Performance"

# ╔═╡ 36863f9d-ef5c-4a26-a30a-3819472f0d86
@allocated select(responces(), :id, :q1)

# ╔═╡ 677d1175-c4e4-4b12-8e33-f60a1655eeb1
@allocated select!(responces(), :id, :q1)

# ╔═╡ 9cba8f70-a6f8-4bb4-bd70-892f5bd3c981
begin
res_df = responces()
@allocated col = res_df[:, :id]
	@allocated col = res_df[!, :id]
en

# ╔═╡ 49a65599-bbe1-4c1d-b3fb-0069cd3d69cf


# ╔═╡ 58f3d66f-165a-4c9d-be74-b6a4c3dfc67e
df = DataFrame(Cfiles = filter(endswith(".csv"), readdir())
df = CSV.read(files, DataFrame)SV.File("grades.csv"))

# ╔═╡ 5522e087-2465-4af7-b8b2-9fb6c210b1c3
#=╠═╡
begin

	a = df[1, :age]
	b = df[2, :age]
	a < b

end
  ╠═╡ =#

# ╔═╡ b936d712-0985-4b4e-b778-e2d802291e5d
typeof(categorical(["A", "B", "C"]))

# ╔═╡ 2193117e-3eb3-455b-92ad-df2c202b3c1b
typeof(categorical(["A", "B", "C"], compress=true))

# ╔═╡ f6752c31-3791-4df5-aa8c-34e4e2f5d596
one_mi_vec = rand(["A", "B", "C", "D"], 1_000_000)

# ╔═╡ bf9d11c7-b02c-4ead-93d7-ea27c409cd29
Base.summarysize(categorical(one_mi_vec))

# ╔═╡ f5503402-91b9-43c3-8cf9-72b2e872e997
Base.summarysize(one_mi_vec)

# ╔═╡ 304b84ec-94e9-463f-bbb0-5272aaf55426
Base.summarysize(categorical(one_mi_vec; compress=true))

# ╔═╡ 30e7c5d8-1085-400d-9600-985d4bdc0574


# ╔═╡ 6c503688-b1c4-4e7e-9db1-b0fbc033bf98
# ╠═╡ disabled = true
#=╠═╡
begin
	df = fix_date_column(wrong_types())
	sort(df, :date)
end
  ╠═╡ =#

# ╔═╡ 65784924-0874-4600-8c9d-dc8fc57d29a9
# ╠═╡ disabled = true
#=╠═╡
df = CSV.read("grades.csv", DataFrame)
  ╠═╡ =#

# ╔═╡ dd8d582e-8ab4-43fa-b6fb-21789ed2b770
#=╠═╡
begin
files = filter(endswith(".csv"), readdir())
df = CSV.read(files, DataFrame)
end
  ╠═╡ =#

# ╔═╡ 888fd313-194d-422d-96cb-7ae48b1d190c
# ╠═╡ disabled = true
#=╠═╡
df = CSV.read("grades.csv", DataFrame)
  ╠═╡ =#

# ╔═╡ 8072e0c1-d46a-4480-8c01-6cebfae16fe7
# ╠═╡ disabled = true
#=╠═╡
begin
	df = fix_age_column(wrong_types())
	sort(df, :age)
end
  ╠═╡ =#

# ╔═╡ 15179ee6-905d-4733-a847-0239f062095f
# ╠═╡ disabled = true
#=╠═╡
begin
df = grades_2020()
df.grade_2020 = plus_one.(df.grade_2020)
df
end
  ╠═╡ =#

# ╔═╡ 00000000-0000-0000-0000-000000000001
PLUTO_PROJECT_TOML_CONTENTS = """
[deps]
CSV = "336ed68f-0bac-5ca0-87d4-7b16caf5d00b"
CategoricalArrays = "324d7699-5711-5eae-9e2f-1d82baa6b597"
DataFrames = "a93c6f00-e57d-5684-b7b6-d8193f3e46c0"
Dates = "ade2ca70-3891-5945-98fb-dc099432e06a"
Random = "9a3f8284-a2c9-5f02-9a11-845980a1fd5c"
Statistics = "10745b16-79ce-11e8-11f9-7d13ad32a3b2"

[compat]
CSV = "~1.3.0"
CategoricalArrays = "~1.1.1"
DataFrames = "~1.8.3"
"""

# ╔═╡ 00000000-0000-0000-0000-000000000002
PLUTO_MANIFEST_TOML_CONTENTS = """
# This file is machine-generated - editing it directly is not advised

julia_version = "1.13.3"
manifest_format = "2.1"
project_hash = "3cdaf98f393c919b7e368fd2768a477d685e519b"

[[deps.ArgTools]]
uuid = "0dad84c5-d112-42e6-8d28-ef12dabb789f"
version = "1.1.2"

[[deps.Artifacts]]
uuid = "56f22d72-fd6d-98f1-02f0-08ddc0907c33"
version = "1.11.0"

[[deps.Base64]]
uuid = "2a0f44e3-6c83-55bd-87e4-b1978d98bd5f"
version = "1.11.0"

[[deps.CSV]]
deps = ["CodecZlib", "DataStrings", "Dates", "Downloads", "Durations", "Mmap", "Parsers", "PooledArrays", "PrecompileTools", "Printf", "Tables", "Unicode"]
git-tree-sha1 = "feb15aa037b0004ed9a988a05bb6f5833a670ac7"
registries = "General"
uuid = "336ed68f-0bac-5ca0-87d4-7b16caf5d00b"
version = "1.3.0"

    [deps.CSV.extensions]
    CSVDataDecimalsExt = "DataDecimals"
    CSVFilePathsBaseExt = "FilePathsBase"
    CSVInlineStringsExt = "InlineStrings"

    [deps.CSV.weakdeps]
    DataDecimals = "3e2245cb-6932-498d-a7cf-39d39de8bde3"
    FilePathsBase = "48062228-2e41-5def-b9a4-89aafe57970f"
    InlineStrings = "842dd82b-1e85-43dc-bf29-5d0ee9dffc48"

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

[[deps.CodecZlib]]
deps = ["TranscodingStreams", "Zlib_jll"]
git-tree-sha1 = "970758a3d591a2a5c2a907c53f2e2f8c1b1d3537"
registries = "General"
uuid = "944b1d66-785c-5afd-91f1-9de20f533193"
version = "0.7.9"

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

[[deps.DataStrings]]
git-tree-sha1 = "b8032263d364177a0b192ea15f277df4e6ab07e2"
registries = "General"
uuid = "48204bd6-5611-42ea-b167-fc1d713f9be2"
version = "1.1.0"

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

[[deps.Downloads]]
deps = ["ArgTools", "FileWatching", "LibCURL", "NetworkOptions"]
uuid = "f43a241f-c20a-4ad4-852c-f6b1247861c6"
version = "1.7.0"

[[deps.Durations]]
deps = ["Dates"]
git-tree-sha1 = "407b209d76168dcc4355f9dcc4d3b3aaa60dfb3e"
registries = "General"
uuid = "41ac09f5-0a95-4810-aa18-c88bf48ee130"
version = "1.4.1"

    [deps.Durations.extensions]
    DurationsArrowExt = "Arrow"
    DurationsTimeZonesExt = "TimeZones"

    [deps.Durations.weakdeps]
    Arrow = "69666777-d1a9-59fb-9406-91d4454c9d45"
    TimeZones = "f269a46b-ccf7-5d73-abea-4c690281aa53"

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

[[deps.LibCURL]]
deps = ["LibCURL_jll", "MozillaCACerts_jll"]
uuid = "b27032c2-a3e7-50c8-80cd-2d36dbcbfd21"
version = "1.0.0"

[[deps.LibCURL_jll]]
deps = ["Artifacts", "CompilerSupportLibraries_jll", "LibSSH2_jll", "Libdl", "OpenSSL_jll", "Zlib_jll", "Zstd_jll", "nghttp2_jll"]
uuid = "deac9b47-8bc7-5906-a0fe-35ac56dc84c0"
version = "8.22.0+0"

[[deps.LibSSH2_jll]]
deps = ["Artifacts", "CompilerSupportLibraries_jll", "Libdl", "OpenSSL_jll", "Zlib_jll"]
uuid = "29816b5a-b9ab-546f-933c-edad1886dfa8"
version = "1.11.104+0"

[[deps.Libdl]]
uuid = "8f399da3-3557-5675-b5ff-fb832c97cbdb"
version = "1.11.0"

[[deps.LinearAlgebra]]
deps = ["Libdl", "OpenBLAS_jll", "libblastrampoline_jll"]
uuid = "37e2e46d-f89d-539d-b4ee-838fcccc9c8e"
version = "1.13.0"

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

[[deps.Mmap]]
uuid = "a63ad114-7e13-5084-954f-fe012c677804"
version = "1.11.0"

[[deps.MozillaCACerts_jll]]
uuid = "14a3606d-f60d-562e-9121-12d972cd8159"
version = "2026.10.20"

[[deps.NetworkOptions]]
uuid = "ca575930-c2e3-43a9-ace4-1e988b2c1908"
version = "1.3.0"

[[deps.OpenBLAS_jll]]
deps = ["Artifacts", "CompilerSupportLibraries_jll", "Libdl"]
uuid = "4536629a-c528-5b80-bd46-f80d51c5b363"
version = "0.3.30+0"

[[deps.OpenSSL_jll]]
deps = ["Artifacts", "Libdl"]
uuid = "458c3c95-2e84-50aa-8efc-19380b2a3a95"
version = "3.5.8+0"

[[deps.OrderedCollections]]
git-tree-sha1 = "b079a6affebde167dad8ffe0d670b53917fbcb68"
registries = "General"
uuid = "bac558e1-5e72-5ebc-8fee-abe8a469f55d"
version = "2.0.3"

[[deps.Parsers]]
deps = ["Dates", "PrecompileTools"]
git-tree-sha1 = "e5ae52d1f4f19a9591d615cb0f1ef8d415b40933"
registries = "General"
uuid = "69de0a69-1ddd-5017-9359-2bf0b02dc9f0"
version = "3.0.6"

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

[[deps.Requires]]
deps = ["UUIDs"]
git-tree-sha1 = "62389eeff14780bfe55195b7204c0d8738436d64"
registries = "General"
uuid = "ae029012-a4dd-5104-9daa-d747884805df"
version = "1.3.1"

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

[[deps.TranscodingStreams]]
git-tree-sha1 = "0c45878dcfdcfa8480052b6ab162cdd138781742"
registries = "General"
uuid = "3bb67fe8-82b1-5028-8e26-92a6c54297fa"
version = "0.11.3"

[[deps.UUIDs]]
deps = ["Random", "SHA"]
uuid = "cf7118a7-6976-5b1a-9a39-7adc72f591a4"
version = "1.11.0"

[[deps.Unicode]]
uuid = "4ec0a83e-493e-50e2-b9ac-8f72acf5a8f5"
version = "1.11.0"

[[deps.Zlib_jll]]
deps = ["Libdl"]
uuid = "83775a58-1f1d-513f-b197-d71354ab007a"
version = "1.3.2+0"

[[deps.Zstd_jll]]
deps = ["CompilerSupportLibraries_jll", "Libdl"]
uuid = "3161d3a3-bdf6-5164-811a-617609db77b4"
version = "1.5.7+1"

[[deps.libblastrampoline_jll]]
deps = ["Artifacts", "Libdl"]
uuid = "8e850b90-86db-534c-a0d3-1478176c7d93"
version = "5.15.0+0"

[[deps.nghttp2_jll]]
deps = ["Artifacts", "CompilerSupportLibraries_jll", "Libdl"]
uuid = "8e850ede-7688-5339-a07c-302acd2aaf8d"
version = "1.70.0+0"

[registries.General]
url = "https://github.com/JuliaRegistries/General.git"
uuid = "23338594-aafe-5451-b93e-139f81909106"
"""

# ╔═╡ Cell order:
# ╟─14615b54-3236-4ad7-8809-c7b9c705bf29
# ╠═bdd09f6a-eb88-11f1-ae6f-a327070371a0
# ╠═3a2ce046-95e3-4696-8a14-b0d9ffc306ce
# ╠═96b5258c-85a7-459d-a799-e1796752465d
# ╠═65784924-0874-4600-8c9d-dc8fc57d29a9
# ╠═524f97c2-faaf-4318-b786-c102f6f6952e
# ╠═a62a89c3-630b-4a5b-8519-4e9856333b8a
# ╠═e9cb8b39-01a2-4f37-9758-fdbd1fd4da73
# ╠═0afeb4de-a3cc-4137-b435-432d6d6af61a
# ╠═5b88404a-b96f-42be-bf91-e77e58f6ace6
# ╠═f5170180-c46a-4bdd-8009-ae5d3f130c8d
# ╠═339c7d66-2bd3-4133-a8c5-8f94faea0f97
# ╠═a5f82493-2b24-4f5d-a9c9-633d1c6b739a
# ╠═96e09bb5-bd65-4cef-83ff-0c4ee21064ab
# ╠═f555c5aa-0556-40ee-97f8-bf5b046ebdf2
# ╠═dd587538-bfd7-49cc-a7c0-bcec04c2ea7f
# ╠═5a4b3590-fc59-42d7-a833-b3f537fc8c3b
# ╠═053bd8c6-e90d-4a33-92ba-638c0731db07
# ╠═3a274f16-0e27-45fe-b967-84709ec50ae0
# ╠═9eeac26b-6300-4fc7-b841-9d38444f75e3
# ╟─3e0e9754-dff8-47d7-9f76-7cbdf20904e5
# ╠═6038b1bf-35d1-4108-83fa-519b990fea8a
# ╠═bd902b49-c812-4ad4-98ff-f0a801134411
# ╠═2d799284-fac8-4998-8db4-dfe324facb19
# ╠═5b2546d4-a86a-4282-a6dc-92267fd761ca
# ╠═832ed7b5-2dcb-4c36-bc9f-97cc284c6ed0
# ╠═0d0061f5-01af-4c45-ad9c-efc57138e666
# ╠═6c503688-b1c4-4e7e-9db1-b0fbc033bf98
# ╠═ca8895eb-d425-4383-9169-ca9ec24eaf1d
# ╠═c36e130e-17b6-4a6a-b9f6-16af426c616e
# ╠═faabe76b-a423-4410-a69c-38ddb405a9cf
# ╠═5a58f6f4-ba11-49ee-9d77-dbc9198ede96
# ╠═8072e0c1-d46a-4480-8c01-6cebfae16fe7
# ╠═03fe536a-f597-44d8-b71e-96dfcec5a0b8
# ╠═a31a92ac-f272-42d3-b727-2765b2471ac2
# ╠═5522e087-2465-4af7-b8b2-9fb6c210b1c3
# ╟─855086ca-b203-4a80-a74c-02b4487c0b63
# ╠═ae4fb8ab-20b6-463b-b405-1d2ad092825c
# ╠═4cd2f041-e8e0-4f41-9798-4a0a5e6671d9
# ╠═f0827a83-cb6f-4a24-a5b5-f52de5270d24
# ╠═fcae1086-9f6d-467d-bb1e-d544350c0d43
# ╠═e6c482bc-6292-42d2-be46-4026478aa496
# ╠═e895ef7c-8904-4c3d-941f-8ba18edadb9a
# ╠═09e15b4a-669f-4a2b-84f1-2255c578dd3e
# ╠═000b8c1b-468a-4aea-9d52-54d64e4cb2f8
# ╠═3dc153c0-6443-4530-91dc-3c6d9bc59686
# ╠═1c283037-9585-461b-8f66-11d92027de20
# ╟─e605cbbc-a506-414e-9f1a-d02bfbfc7e57
# ╠═7ed3b8b3-4e74-4053-a9c7-60f232363258
# ╠═40e17045-f603-45fb-8b0d-d793bc7a0a0d
# ╠═7ffec7a7-1d83-4cd7-b0fa-26f627f7db32
# ╠═03fb0bc0-af45-4cfe-a8af-96a740f05dd9
# ╠═635f1ddf-16ef-400a-bf85-f7f2d9f1358b
# ╠═aa07b3ee-f991-48d1-9e57-ca5f9ffe1750
# ╠═47639668-b6b2-4e21-94c3-e56db564e7da
# ╠═54c9508d-f174-4577-bee5-c7db2cca2a67
# ╠═15179ee6-905d-4733-a847-0239f062095f
# ╠═3c6f1887-7d02-4778-9089-a99def569530
# ╠═b9b268c8-df06-4b11-a6aa-2240121429e0
# ╠═86017711-8a32-4576-9f9d-fc77f0c20aa8
# ╠═3afe9a99-2c67-4ee8-9739-258d1af15394
# ╟─317a9dc4-9530-4db9-8e25-0702998b28d6
# ╠═179cd77f-c27e-43f1-9fb3-d72b089faea2
# ╠═52669c86-26fe-4bb9-a6ae-79dd15bc64c1
# ╠═25337d3a-812b-4837-902d-54c4bb239346
# ╠═eec8ca8c-1765-4b79-b22d-b2545519e31c
# ╠═ce0cd5c4-3008-4272-b066-20d20b293050
# ╠═8d58d080-3a23-437f-adf8-03b6d814c3a8
# ╠═1a5a2f6d-4f2a-46b0-a587-f919b1453a05
# ╠═0f4938a0-83f5-43c3-a83e-da9f6e191c0a
# ╠═18ed71ac-d249-4882-a1cc-f86aa3cadb82
# ╟─2ab17c71-ea78-44a6-a24f-4567a5433202
# ╠═44cd2be0-cf6e-4d68-8d7e-05088ead10df
# ╠═e1f3d271-a0e0-4a7d-b708-77cd33aeb058
# ╠═dce0a132-620f-4b85-a5b2-621e697d0139
# ╠═f9af6be1-43c4-4c8c-918e-60a3c3fcc194
# ╠═0c8d18ad-ca7e-40dc-bf83-6e822c905722
# ╠═e65abc2e-4208-4877-9153-17b3e36a998d
# ╠═b86aa94c-aeb9-45aa-8bd2-ed253c105167
# ╠═df4f7587-9e34-416f-bd70-bce506f8552d
# ╠═e4caa8a4-d0f5-4b37-8b01-027192d4a964
# ╠═00b02f60-bbfc-4bee-b65e-6d57550fe3a3
# ╠═a906f4cd-ac83-4233-b820-7616860321b9
# ╠═15fa6e93-0344-41c6-8a7c-5e1676a37cad
# ╠═f638202f-7f25-4c94-a035-a612a298d505
# ╠═63fc449e-96dc-4765-926b-3cfa530fa1b0
# ╠═d780a131-4ca5-48a0-a946-cc5d09a555b8
# ╠═16010e9d-fddb-4207-9a78-f791182828f2
# ╠═09d2b974-90d9-42c0-8121-970418850e2a
# ╠═bb2b67ed-1802-400f-90f6-0aa35c717956
# ╠═3b4acefa-a9f8-4a03-b9be-6068b3f66242
# ╠═adbb45d8-9b93-4715-bffb-7f889e0578ab
# ╠═197d2c00-5b2a-44c5-9271-1ea245d6c6ab
# ╠═674562d3-ffc2-4f02-ba7b-4816477fc5b8
# ╠═1686b624-cfba-4b3a-a505-3fae9dd834c8
# ╠═028b6e0e-57c3-4bad-89d1-4e72ae21e1e3
# ╟─b54d0794-e81f-4ceb-a210-a0cd87f6756d
# ╠═36863f9d-ef5c-4a26-a30a-3819472f0d86
# ╠═677d1175-c4e4-4b12-8e33-f60a1655eeb1
# ╠═9cba8f70-a6f8-4bb4-bd70-892f5bd3c981
# ╠═49a65599-bbe1-4c1d-b3fb-0069cd3d69cf
# ╠═888fd313-194d-422d-96cb-7ae48b1d190c
# ╠═58f3d66f-165a-4c9d-be74-b6a4c3dfc67e
# ╠═dd8d582e-8ab4-43fa-b6fb-21789ed2b770
# ╠═b936d712-0985-4b4e-b778-e2d802291e5d
# ╠═2193117e-3eb3-455b-92ad-df2c202b3c1b
# ╠═e480f26b-c0ee-4c3e-a584-a099553510bf
# ╠═f6752c31-3791-4df5-aa8c-34e4e2f5d596
# ╠═bf9d11c7-b02c-4ead-93d7-ea27c409cd29
# ╠═f5503402-91b9-43c3-8cf9-72b2e872e997
# ╠═304b84ec-94e9-463f-bbb0-5272aaf55426
# ╠═30e7c5d8-1085-400d-9600-985d4bdc0574
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
