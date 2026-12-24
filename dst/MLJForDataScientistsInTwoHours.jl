### A Pluto.jl notebook ###
# v1.1.2

using Markdown
using InteractiveUtils

# ╔═╡ a91b8fe8-ffa0-11f1-968f-f9f8f0370da8
begin
	using Pkg
	Pkg.activate("../")
end

# ╔═╡ cbef955f-de38-49f6-b946-f5059216f3b5
using MLJ

# ╔═╡ fd216154-d0be-4d75-8904-11560142083a
md"# Warm up"

# ╔═╡ 1ef4a493-cb57-4790-82c8-ba333869a210
X_iris, y_iris = @load_iris

# ╔═╡ 1229244e-91f1-426f-aee1-12f57b5b01f1
schema(X_iris)

# ╔═╡ 6b13392d-3ef4-4b42-8973-0cc767573227
y_iris[1:4]

# ╔═╡ c444086a-4ed1-4960-a44e-8396b2e50a2b
levels(y_iris)

# ╔═╡ 40f73855-ea19-4583-b8ee-3b2d63b74933
DecisionTree = @load DecisionTreeClassifier pkg=DecisionTree

# ╔═╡ 1c46ec65-933c-4814-a7b5-f065b76906f4
model = DecisionTree(min_samples_split=5)

# ╔═╡ 86b804f2-ccaa-4e45-a70f-6d6afd842d72
mach = machine(model, X_iris, y_iris)

# ╔═╡ effec908-73ca-40be-8637-0e33bbcfc3b5
train_rows = vcat(1:60, 91:150)

# ╔═╡ 57e1f669-d998-4f63-a222-a121e6823bcf
fit!(mach, rows=train_rows)

# ╔═╡ 37f2fc6e-0d1c-4e04-890f-43c95458307f
fitted_params(mach)

# ╔═╡ 3403cd8c-bfa5-45b3-b338-4695172a1aff
mach.model.min_samples_split = 10

# ╔═╡ d98edaf2-d61b-461d-8bb7-f1d539c6ecb7
fit!(mach, rows=train_rows)

# ╔═╡ fd484973-15f8-404e-9569-96cb65813d0b
predict(mach, rows=71:73)

# ╔═╡ 1dc169f0-5252-4bfb-a1ae-8c44309b53a4
Xnew = (
	sepal_length = [5.1, 6.3], 
	sepal_width = [3.0, 2.5], 
	petal_length = [1.4, 4.9], 
	petal_width = [0.3, 1.5]
)

# ╔═╡ 813a0518-53ec-4489-b250-1f2eedd90875
yhat = predict(mach, Xnew)

# ╔═╡ 9d64929f-ec57-4073-95bd-b12609f6c1f2
pdf.(yhat, "virginica")

# ╔═╡ ae5fdc67-fbb0-4887-a6c7-03de6752de60
yhat[2]

# ╔═╡ 776371d9-d3b9-4e57-acec-301e9825fc4a
md"# Getting the Telco data"

# ╔═╡ 657b237b-0158-41fc-bc16-8605f4519cf8
import DataFrames

# ╔═╡ cde4a384-c338-449a-9062-969a61f08828
begin
	data = OpenML.load(42178)
	df0 = DataFrames.DataFrame(data)
	first(df0, 4)
end

# ╔═╡ 9cbe0557-7acc-4d60-ac3e-d1513106b976
md"# Type coercion"

# ╔═╡ 3ef464a3-1b18-4239-8bde-26ad71907ad8
schema(df0) |> DataFrames.DataFrame

# ╔═╡ d67fe883-ba7c-497e-878b-0595a7dbe9ac
df0.TotalCharges

# ╔═╡ 63c94be7-1b29-4643-92a1-ffcbffeccc4a
fix_blanks(v) = map(v) do x
	if x == " "
		return "0.0"
	else
		return x
	end
end

# ╔═╡ b16cad7e-b7bf-4412-a2c3-092306c3584f
df0.TotalCharges = fix_blanks(df0.TotalCharges)

# ╔═╡ 5af4e4c7-86c4-4161-b41a-cb26e68fdb54
coerce!(df0, :TotalCharges => Continuous)

# ╔═╡ 49d24364-89b5-4683-9f92-a0771a69ff2b
coerce!(df0, Textual => Multiclass)

# ╔═╡ 5909655a-0b56-4414-93a0-8d1117346d04
schema(df0)

# ╔═╡ 9cd91e52-7bed-4b94-a5cc-dd2839220c0f
coerce!(df0, :Churn => OrderedFactor)

# ╔═╡ 1298932c-d64d-4577-b6d3-550206a02fe6
levels(df0.Churn)

# ╔═╡ 6467f350-03d4-48af-8dac-dac2f838c396
schema(df0) |> DataFrames.DataFrame

# ╔═╡ 44256a46-e4ca-4ec5-a46b-8d56a87db3d2
md"# Preparing"

# ╔═╡ 061ead31-5146-41f5-b072-6e0ac682e74e
import Random.Xoshiro

# ╔═╡ 6dcc76e2-b2ef-416d-a8f8-4bcac72956d1
rng = Xoshiro(123)

# ╔═╡ 6022d66c-e034-45ce-b145-faf971c97985
df, df_test, df_dumped = partition(df0, 0.07, 0.03; stratify=df0.Churn, rng=rng)

# ╔═╡ 16500c08-a4b5-4dbc-bca5-9baf40b2cc13
md"# Splitting data"

# ╔═╡ 799b0031-3fb8-46a8-945f-11001cb68026
function split_data(df::DataFrames.DataFrame)
	y, X = unpack(df, ==(:Churn), !=(:customerID))
end

# ╔═╡ c93aac1c-c093-4c38-a241-4dc2b73d5b58
y, X = split_data(df)

# ╔═╡ fae60371-73b0-4f14-a815-09de32878901
intersect([:Churn, :customerID], schema(X).names)

# ╔═╡ a514e91c-e756-4ea4-83fe-bab8ddf3d752
ytest, Xtest = split_data(df_test)

# ╔═╡ Cell order:
# ╠═a91b8fe8-ffa0-11f1-968f-f9f8f0370da8
# ╠═cbef955f-de38-49f6-b946-f5059216f3b5
# ╟─fd216154-d0be-4d75-8904-11560142083a
# ╠═1ef4a493-cb57-4790-82c8-ba333869a210
# ╠═1229244e-91f1-426f-aee1-12f57b5b01f1
# ╠═6b13392d-3ef4-4b42-8973-0cc767573227
# ╠═c444086a-4ed1-4960-a44e-8396b2e50a2b
# ╠═40f73855-ea19-4583-b8ee-3b2d63b74933
# ╠═1c46ec65-933c-4814-a7b5-f065b76906f4
# ╠═86b804f2-ccaa-4e45-a70f-6d6afd842d72
# ╠═effec908-73ca-40be-8637-0e33bbcfc3b5
# ╠═57e1f669-d998-4f63-a222-a121e6823bcf
# ╠═37f2fc6e-0d1c-4e04-890f-43c95458307f
# ╠═3403cd8c-bfa5-45b3-b338-4695172a1aff
# ╠═d98edaf2-d61b-461d-8bb7-f1d539c6ecb7
# ╠═fd484973-15f8-404e-9569-96cb65813d0b
# ╠═1dc169f0-5252-4bfb-a1ae-8c44309b53a4
# ╠═813a0518-53ec-4489-b250-1f2eedd90875
# ╠═9d64929f-ec57-4073-95bd-b12609f6c1f2
# ╠═ae5fdc67-fbb0-4887-a6c7-03de6752de60
# ╟─776371d9-d3b9-4e57-acec-301e9825fc4a
# ╠═657b237b-0158-41fc-bc16-8605f4519cf8
# ╠═cde4a384-c338-449a-9062-969a61f08828
# ╟─9cbe0557-7acc-4d60-ac3e-d1513106b976
# ╠═3ef464a3-1b18-4239-8bde-26ad71907ad8
# ╠═d67fe883-ba7c-497e-878b-0595a7dbe9ac
# ╠═63c94be7-1b29-4643-92a1-ffcbffeccc4a
# ╠═b16cad7e-b7bf-4412-a2c3-092306c3584f
# ╠═5af4e4c7-86c4-4161-b41a-cb26e68fdb54
# ╠═49d24364-89b5-4683-9f92-a0771a69ff2b
# ╠═5909655a-0b56-4414-93a0-8d1117346d04
# ╠═9cd91e52-7bed-4b94-a5cc-dd2839220c0f
# ╠═1298932c-d64d-4577-b6d3-550206a02fe6
# ╠═6467f350-03d4-48af-8dac-dac2f838c396
# ╟─44256a46-e4ca-4ec5-a46b-8d56a87db3d2
# ╠═061ead31-5146-41f5-b072-6e0ac682e74e
# ╠═6dcc76e2-b2ef-416d-a8f8-4bcac72956d1
# ╠═6022d66c-e034-45ce-b145-faf971c97985
# ╟─16500c08-a4b5-4dbc-bca5-9baf40b2cc13
# ╠═799b0031-3fb8-46a8-945f-11001cb68026
# ╠═c93aac1c-c093-4c38-a241-4dc2b73d5b58
# ╠═fae60371-73b0-4f14-a815-09de32878901
# ╠═a514e91c-e756-4ea4-83fe-bab8ddf3d752
