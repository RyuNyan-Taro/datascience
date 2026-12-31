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
df = DataFrame(data)

# ╔═╡ bd54e531-726d-446c-9695-b1c1a2bb1d23
describe(df)

# ╔═╡ bd0ab554-1908-4d70-a9d7-a54d6394c4bf
y, X = unpack(df, ==(:Class))

# ╔═╡ 664b4d95-77e0-4987-8b70-5da6177cfbb1
md"## Setting the scientific type"

# ╔═╡ f2af114e-13fc-4e8f-a758-9d0528117b5e
scitype(y)

# ╔═╡ 739349fb-24da-4312-9346-6218ce92c9e4
yc = coerce(y, OrderedFactor)

# ╔═╡ e3c08c7e-96ce-476d-a348-59a4366b239d
schema(X)

# ╔═╡ 5b379b97-37a4-4945-8b57-4b847170c080
Xc = coerce(X, :Proline=>Continuous, :Magnesium=>Continuous)

# ╔═╡ 49f948b9-8d06-4f1e-8184-02a994eae66c
describe(Xc, :mean, :std)

# ╔═╡ d4b38742-aa75-4747-a2b7-7a7348ebf595


# ╔═╡ 371708a6-605b-4f3a-8989-98202fd141e3
md"# Getting a baseline"

# ╔═╡ daf59287-00bc-41fe-ab8f-a7a920b034fc
begin
	KNNClassifier = @load KNNClassifier
	MultinomialClassifier = @load MultinomialClassifier pkg=MLJLinearModels
	knn_pipe = Standardizer() |> KNNClassifier()
	multinom_pipe = Standardizer() |> MultinomialClassifier()
end

# ╔═╡ 445c67e2-9906-46a1-bbda-c3950757262b
(Xtrain, Xtest), (ytrain, ytest) = partition((Xc, yc), 0.8, rng=StableRNG(123), multi=true)

# ╔═╡ 375e3ff7-dc6d-4a67-8431-afc2f01e653d
knn = machine(knn_pipe, Xtrain, ytrain)

# ╔═╡ efa1046f-b34a-495c-8d09-a548bc5f3ee0
multinom = machine(multinom_pipe, Xtrain, ytrain)

# ╔═╡ 5c7e0c44-fd6e-48f0-9cd0-c51dbcaaf02b
opts = (
	resampling=Holdout(fraction_train=0.9),
	measures=[log_loss, accuracy]
)

# ╔═╡ 63ce5fd4-9b4a-489d-9954-baa4062bc3fb
evaluate!(multinom; opts...)

# ╔═╡ 60ecf559-82d4-4d7b-9096-1180e3390883
fit!(knn)

# ╔═╡ 0437ff23-e19f-4d75-8a05-d6e8effda3a6
# ╠═╡ disabled = true
#=╠═╡
yhat = predict_mode(knn, Xtest)
  ╠═╡ =#

# ╔═╡ 9be09779-64d0-45e5-90df-0ab7b371f71b
fit!(multinom)

# ╔═╡ c118c690-9edb-41c7-bebd-ae4fc529bef6
yhat = predict_mode(multinom, Xtest)

# ╔═╡ 58210dd7-662c-4f94-9b06-bac90a38577e


# ╔═╡ aba079ef-efd6-41ba-b9ac-1853433a32fb
accuracy(yhat, ytest)

# ╔═╡ 174ed709-6b58-4068-b5e1-a0d62b5061db
begin
	PCA = @load PCA
	pca_pipe = Standardizer() |> PCA(maxoutdim=2)
	pca = machine(pca_pipe, Xtrain)
	fit!(pca)
	W = transform(pca, Xtrain)
end

# ╔═╡ 70c35368-e336-42d4-a1ab-4ca399aca9bc
begin
	x1 = W.x1
	x2 = W.x2
	mask_1 = ytrain .== 1
	mask_2 = ytrain .== 2
	mask_3 = ytrain .== 3

	using Plots
	scatter(x1[mask_1], x2[mask_1], color="red", label="Class 1")
	scatter!(x1[mask_2], x2[mask_2], color="blue", label="Class 2")
	scatter!(x1[mask_3], x2[mask_3], color="yellow", label="Class 3")

	xlabel!("PCA dimension 1")
	ylabel!("PCA dimension 2")
end

# ╔═╡ Cell order:
# ╠═9c03fa14-04bb-11f2-b02a-b1440d6c84b1
# ╠═8fe23b50-6edc-448c-82e7-76a1876ce153
# ╠═79ef0cd9-f7e0-48e2-b6f2-d7d9652ad7ca
# ╠═9e9d43ce-7b11-4697-bcf7-3dc41d62a6be
# ╠═46d0a2b7-dd6b-4fe0-a5d9-834beb46172a
# ╠═a1a79882-e47d-44fa-80ee-9830108282f9
# ╠═bd54e531-726d-446c-9695-b1c1a2bb1d23
# ╠═bd0ab554-1908-4d70-a9d7-a54d6394c4bf
# ╟─664b4d95-77e0-4987-8b70-5da6177cfbb1
# ╠═f2af114e-13fc-4e8f-a758-9d0528117b5e
# ╠═739349fb-24da-4312-9346-6218ce92c9e4
# ╠═e3c08c7e-96ce-476d-a348-59a4366b239d
# ╠═5b379b97-37a4-4945-8b57-4b847170c080
# ╠═49f948b9-8d06-4f1e-8184-02a994eae66c
# ╠═d4b38742-aa75-4747-a2b7-7a7348ebf595
# ╟─371708a6-605b-4f3a-8989-98202fd141e3
# ╠═daf59287-00bc-41fe-ab8f-a7a920b034fc
# ╠═445c67e2-9906-46a1-bbda-c3950757262b
# ╠═375e3ff7-dc6d-4a67-8431-afc2f01e653d
# ╠═efa1046f-b34a-495c-8d09-a548bc5f3ee0
# ╠═5c7e0c44-fd6e-48f0-9cd0-c51dbcaaf02b
# ╠═63ce5fd4-9b4a-489d-9954-baa4062bc3fb
# ╠═60ecf559-82d4-4d7b-9096-1180e3390883
# ╠═0437ff23-e19f-4d75-8a05-d6e8effda3a6
# ╠═9be09779-64d0-45e5-90df-0ab7b371f71b
# ╟─c118c690-9edb-41c7-bebd-ae4fc529bef6
# ╠═58210dd7-662c-4f94-9b06-bac90a38577e
# ╟─aba079ef-efd6-41ba-b9ac-1853433a32fb
# ╠═174ed709-6b58-4068-b5e1-a0d62b5061db
# ╠═70c35368-e336-42d4-a1ab-4ca399aca9bc
