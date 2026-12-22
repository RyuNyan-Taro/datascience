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

# ╔═╡ 16445766-f72f-472a-b9ec-2a1e885746b1
using Distances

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
# ╠═╡ disabled = true
#=╠═╡
begin
	cm = X |> Matrix |> cor
	round.(cm, sigdigits=1)
end
  ╠═╡ =#

# ╔═╡ 054210e5-61a9-44e2-b370-c8c263963ade
begin
	plot(X.Volume, size=(800, 600), linewidth=2, legend=false)
	xlabel!("Tick number")
	ylabel!("Volume")
end

# ╔═╡ fdf621b3-48fe-41da-b34d-88f957ab1d73
begin
	y_cor = coerce(y, OrderedFactor)
	classes(y_cor[1])
end

# ╔═╡ 57d71a5d-4056-496e-9523-f1f037bd105a
cm_cor = countmap(y_cor)

# ╔═╡ 9847832a-2f48-4d45-99ef-d667a592ac92
begin
	LogisticClassifier = @load LogisticClassifier pkg=MLJLinearModels
	X2 = select(X, Not([:Year, :Today]))
	
end

# ╔═╡ 5a5b7ac0-3749-45bc-b6b5-a45282b3f493
# ╠═╡ disabled = true
#=╠═╡
classif = machine(LogisticClassifier(), X2, y)
  ╠═╡ =#

# ╔═╡ 86991269-852a-41e6-a961-134fd49b8bac
# ╠═╡ disabled = true
#=╠═╡
begin
	fit!(classif)
	y_hat = MLJ.predict(classif, X2)
	y_hat[1:3]
end
  ╠═╡ =#

# ╔═╡ d867da94-1b74-4f2d-a980-749fcb37f6e7
# ╠═╡ disabled = true
#=╠═╡
y_hat = predict_mode(classif, X2)
  ╠═╡ =#

# ╔═╡ 2d198329-5f1c-4ccd-b6f4-e034324ca855
begin
	train = 1:findlast(X.Year .< 2005)
	test = last(train)+1:length(y)
end

# ╔═╡ 6ec17367-e0ee-4767-9462-0ca62eee00cd
# ╠═╡ disabled = true
#=╠═╡
y_hat = predict_mode(classif, rows=test)
  ╠═╡ =#

# ╔═╡ 94cd4d25-8306-4ef3-9c1d-747065690d9c
Xnew = (Lag1 = [1.2, 1.5], Lag2 = [1.1, -0.8])

# ╔═╡ e74f4b2f-e719-4cfa-80dd-5b67acab26eb
# ╠═╡ disabled = true
#=╠═╡
y_hat = MLJ.predict(classif, Xnew)
  ╠═╡ =#

# ╔═╡ 5f37bf4e-7e3e-4b46-988c-c5c093f16872
md"# LDA"

# ╔═╡ f939fe5a-8a99-4f80-acab-1ca0ce26657f
BayesianLDA = @load BayesianLDA pkg=MultivariateStats

# ╔═╡ 0908b9db-aa7b-4a2c-929d-fad3a70059b7
X3 = select(X2, [:Lag1, :Lag2])

# ╔═╡ a8ef61e0-91c8-4986-9646-f917490c9317
LDA = @load LDA pkg=MultivariateStats

# ╔═╡ 6b9ca3ad-6944-4531-8e89-728fadc75fb6
md"# QDA"

# ╔═╡ 6b5bc767-dcd0-4ec9-a782-2a2646b486a5
BayesianQDA = @load BayesianQDA pkg=MLJScikitLearnInterface

# ╔═╡ 22980a4a-b1a1-4c6a-b629-e52a6d85b57d
md"# KNN"

# ╔═╡ a1794d4b-804a-40a0-93fc-13b2253c541e
KNNClassifier = @load KNNClassifier

# ╔═╡ 4f86f775-6b47-47d5-9e3a-5808954dc2ee
knnc = KNNClassifier(K=1)

# ╔═╡ 41810b3f-8e21-4a5b-b4a0-1712ed6024cc
md"# Caravan insurance data"

# ╔═╡ bfa39bf9-561c-4c1a-b906-35a0aeafd64e
caravan = dataset("ISLR", "Caravan")

# ╔═╡ f68c25f4-af64-4511-bd71-67b4c208fdb0
size(caravan)

# ╔═╡ 0cc3726e-6d11-4f7c-891e-506666342499
purchase = caravan.Purchase

# ╔═╡ 56f4879d-5c0b-4fd0-b1e9-6f6d5ad5d3bd
pur_vals = unique(purchase)

# ╔═╡ 74e6b13c-15fd-4c3d-87bc-5c58d2e143c3
nl1 = sum(purchase .== pur_vals[1])

# ╔═╡ fa465f25-656d-470c-bd8a-d02e0365b61f
nl2 = sum(purchase .== pur_vals[2])

# ╔═╡ 6cadb114-1493-4934-80b5-02c5e0f76be5
println("#$(pur_vals[1]) ", nl1)

# ╔═╡ b868a57a-42ae-41c3-be01-ae7bea6d795b
println("#$(pur_vals[2]) ", nl2)

# ╔═╡ 306f88a0-d6bc-469f-afe8-f015246cc141
car_y, car_X = unpack(caravan, ==(:Purchase))

# ╔═╡ 59d671b3-5f26-4dc4-83d2-0a4700eac938
mstd = machine(Standardizer(), car_X)

# ╔═╡ 5ce5359a-2951-4597-8df1-4f42ea629d9b
fit!(mstd)

# ╔═╡ 236ac29b-f3ec-4441-91d8-009d385fdeaf
car_Xs = MLJ.transform(mstd, car_X)

# ╔═╡ a164a7a0-5e6d-4483-91da-45a30e023519
var(car_Xs[:,1]) |> r3

# ╔═╡ 88f8e7b2-5ede-4061-beae-8518cb2174f8
car_test = 1:1000

# ╔═╡ 05d7d5e4-f32d-4af4-915e-11fe0e73e59c
car_train = last(car_test)+1:nrows(car_Xs)

# ╔═╡ 76209acd-9308-437a-964d-e04d07fb08cf
mean(car_y[test] .!= "No") |> r3

# ╔═╡ abb9e652-3d59-4e1d-8a57-5927fa36da21
fit!(classif, rows=train)

# ╔═╡ b71c38fc-3f8d-4ce0-931a-c6e1f701609b
fit!(classif, rows=train)

# ╔═╡ b15cb6ac-3d34-4718-a05b-5ca86eac9f5a
fit!(classif, rows=train)

# ╔═╡ b957a353-0231-4d29-bd0e-e6a86b30099e
fit!(classif, rows=train)

# ╔═╡ 7fe22143-e07d-449b-af2a-8374c5a9d8a5
fit!(classif, rows=train)

# ╔═╡ e2f47f89-00f4-4d93-a95d-197f0b6f6195
fit!(classif, rows=car_train)

# ╔═╡ cbf2dc28-fe39-4372-97e1-ceb658a43d8f
fit!(classif, rows=car_train)

# ╔═╡ c3111e7b-4c79-4518-8f9d-8ab947645c84
cross_entropy(y_hat, y) |> mean |> r3

# ╔═╡ ce39d337-5579-4d14-8304-c68fa79df6c0
misclassification_rate(y_hat, y) |> r3

# ╔═╡ 64664213-fadb-4f26-80c2-9e81d9c58f37
begin
	Plots.bar(categories, vals, title="Bar Chart Example", legend=false)
	ylabel!("NUmber of occurrences")
end

# ╔═╡ b6a67b86-3a45-40ca-8cdf-c55f413ffd20
begin
	@show false_positive(cm)
	@show accuracy(y_hat, y) |> r3
	@show positive_predictive_value(y_hat, y) |> r3
	@show recall(y_hat, y) |> r3
	@show f1score(y_hat, y) |> r3
end

# ╔═╡ fa013fa0-69a2-4920-b470-05208983c526
accuracy(y_hat, y[test]) |> r3

# ╔═╡ f5fdd92a-651e-465b-b3d6-2b64d75370b8
y_hat |> pprint

# ╔═╡ 79f81c59-4ad3-4bbe-9799-9d5133ca4c74
mode.(y_hat)

# ╔═╡ a907d0a0-268d-4aef-8b5f-ff079d453b2b
accuracy(y_hat, y[test]) |> r3

# ╔═╡ 57306550-8908-4936-8aff-80c68949f9fd
accuracy(y_hat, y[test]) |> r3

# ╔═╡ 3ae60ecc-3d6b-4a6b-8648-847f01231551
accuracy(y_hat, y[test]) |> r3

# ╔═╡ cf73da5b-73f4-40c4-b36b-a2ba04f9d573
accuracy(y_hat, y[test]) |> r3

# ╔═╡ ba603ed6-9ad7-438e-85d1-ff30681f4b86
accuracy(y_hat, car_y[car_test]) |> r3

# ╔═╡ 4990fbb4-757b-4e6c-8242-89553777abf1
accuracy(y_hat, car_y[car_test]) |> r3

# ╔═╡ 2e8c9368-fd7b-42de-bd0b-a7896cb72ff8
auc(y_hat, car_y[car_test])

# ╔═╡ dfb712ea-1011-43b0-b9a3-de1ddb652ebd
begin
	fprs, tprs, thresholds = roc_curve(y_hat, car_y[car_test])

	plot(fprs, tprs, linewidth=2, size=(800,600))
	xlabel!("False Positive Rate")
	ylabel!("True Positive Rate")
end

# ╔═╡ 4dc9f4e3-e415-4d2d-a7ca-657938dbbe68


# ╔═╡ a7cdc4c3-2209-4217-980a-8f4acc718fcf
# ╠═╡ disabled = true
#=╠═╡
y_hat = predict_mode(classif, rows=test)
  ╠═╡ =#

# ╔═╡ 8beb358c-5dec-4566-bc1c-edc8b668593a
# ╠═╡ disabled = true
#=╠═╡
classif = machine(BayesianLDA(), X3, y)
  ╠═╡ =#

# ╔═╡ 0abd2c39-c3ad-4233-ab3e-87b2fed90fd4
y_hat = MLJ.predict(classif, rows=car_test)

# ╔═╡ c9bc79b8-c9ac-40b1-872d-1cb3a5c1c126
begin
	categories, vals = collect(keys(cm)), collect(values(cm))
end

# ╔═╡ 90ed89ce-9ec0-41f1-b1db-8bf0ac7691e6
# ╠═╡ disabled = true
#=╠═╡
classif = machine(BayesianQDA(), X3, y)
  ╠═╡ =#

# ╔═╡ 52be1d56-9a94-4316-8e53-d531367194ed
# ╠═╡ disabled = true
#=╠═╡
y_hat = predict_mode(classif, rows=car_test)
  ╠═╡ =#

# ╔═╡ 03622486-85f1-402a-8676-a20bfdc9ae29
# ╠═╡ disabled = true
#=╠═╡
y_hat = predict_mode(classif, rows=test)
  ╠═╡ =#

# ╔═╡ fd48e9c6-7331-4dde-8115-829588a92cf2
cm = countmap(purchase)

# ╔═╡ 7d736f29-67e5-4b3b-ae90-5b9e7a0a9e47
classif = machine(LogisticClassifier(), car_Xs, car_y)

# ╔═╡ 971cfb4d-71a0-41b4-a954-f644a1187924
# ╠═╡ disabled = true
#=╠═╡
classif = machine(LDA(dist=CosineDist()),  X3, y)
  ╠═╡ =#

# ╔═╡ 6934e4fd-7794-494c-a53a-7f53af61d7cc
# ╠═╡ disabled = true
#=╠═╡
cm = confusion_matrix(y_hat, y)
  ╠═╡ =#

# ╔═╡ 48227ea4-f943-4a5b-a94b-f947fb778fee
# ╠═╡ disabled = true
#=╠═╡
y_hat = predict_mode(classif, rows=test)
  ╠═╡ =#

# ╔═╡ b77d901e-4eb6-4925-a604-2271d25b8a6c
# ╠═╡ disabled = true
#=╠═╡
y_hat = predict_mode(classif, rows=test)
  ╠═╡ =#

# ╔═╡ f228087e-37c7-44da-80c5-6b33bc2168d3
# ╠═╡ disabled = true
#=╠═╡
y_hat = predict_mode(classif, rows=car_test)
  ╠═╡ =#

# ╔═╡ 9c039972-10e0-4a46-84fb-581cc13a7e28
# ╠═╡ disabled = true
#=╠═╡
classif = machine(knnc, X3, y)
  ╠═╡ =#

# ╔═╡ 3a74f66b-309e-4c99-a625-0cf85d2415d8
# ╠═╡ disabled = true
#=╠═╡
classif = machine(KNNClassifier(K=3), car_Xs, car_y)
  ╠═╡ =#

# ╔═╡ 369a9fea-1296-499e-8830-1f65fe2a1c2d
categories, vals = collect(keys(cm_cor)), collect(values(cm_cor))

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
# ╠═fdf621b3-48fe-41da-b34d-88f957ab1d73
# ╠═57d71a5d-4056-496e-9523-f1f037bd105a
# ╠═369a9fea-1296-499e-8830-1f65fe2a1c2d
# ╠═64664213-fadb-4f26-80c2-9e81d9c58f37
# ╠═9847832a-2f48-4d45-99ef-d667a592ac92
# ╠═5a5b7ac0-3749-45bc-b6b5-a45282b3f493
# ╠═86991269-852a-41e6-a961-134fd49b8bac
# ╠═c3111e7b-4c79-4518-8f9d-8ab947645c84
# ╠═d867da94-1b74-4f2d-a980-749fcb37f6e7
# ╠═ce39d337-5579-4d14-8304-c68fa79df6c0
# ╠═6934e4fd-7794-494c-a53a-7f53af61d7cc
# ╠═b6a67b86-3a45-40ca-8cdf-c55f413ffd20
# ╠═2d198329-5f1c-4ccd-b6f4-e034324ca855
# ╠═abb9e652-3d59-4e1d-8a57-5927fa36da21
# ╠═6ec17367-e0ee-4767-9462-0ca62eee00cd
# ╠═fa013fa0-69a2-4920-b470-05208983c526
# ╠═94cd4d25-8306-4ef3-9c1d-747065690d9c
# ╠═e74f4b2f-e719-4cfa-80dd-5b67acab26eb
# ╠═f5fdd92a-651e-465b-b3d6-2b64d75370b8
# ╠═79f81c59-4ad3-4bbe-9799-9d5133ca4c74
# ╟─5f37bf4e-7e3e-4b46-988c-c5c093f16872
# ╠═f939fe5a-8a99-4f80-acab-1ca0ce26657f
# ╠═0908b9db-aa7b-4a2c-929d-fad3a70059b7
# ╠═8beb358c-5dec-4566-bc1c-edc8b668593a
# ╠═b71c38fc-3f8d-4ce0-931a-c6e1f701609b
# ╠═03622486-85f1-402a-8676-a20bfdc9ae29
# ╠═a907d0a0-268d-4aef-8b5f-ff079d453b2b
# ╠═a8ef61e0-91c8-4986-9646-f917490c9317
# ╠═16445766-f72f-472a-b9ec-2a1e885746b1
# ╠═971cfb4d-71a0-41b4-a954-f644a1187924
# ╠═b15cb6ac-3d34-4718-a05b-5ca86eac9f5a
# ╠═b77d901e-4eb6-4925-a604-2271d25b8a6c
# ╠═57306550-8908-4936-8aff-80c68949f9fd
# ╟─6b9ca3ad-6944-4531-8e89-728fadc75fb6
# ╠═6b5bc767-dcd0-4ec9-a782-2a2646b486a5
# ╠═90ed89ce-9ec0-41f1-b1db-8bf0ac7691e6
# ╠═b957a353-0231-4d29-bd0e-e6a86b30099e
# ╠═48227ea4-f943-4a5b-a94b-f947fb778fee
# ╠═3ae60ecc-3d6b-4a6b-8648-847f01231551
# ╟─22980a4a-b1a1-4c6a-b629-e52a6d85b57d
# ╠═a1794d4b-804a-40a0-93fc-13b2253c541e
# ╠═4f86f775-6b47-47d5-9e3a-5808954dc2ee
# ╠═9c039972-10e0-4a46-84fb-581cc13a7e28
# ╠═7fe22143-e07d-449b-af2a-8374c5a9d8a5
# ╠═a7cdc4c3-2209-4217-980a-8f4acc718fcf
# ╠═cf73da5b-73f4-40c4-b36b-a2ba04f9d573
# ╟─41810b3f-8e21-4a5b-b4a0-1712ed6024cc
# ╠═bfa39bf9-561c-4c1a-b906-35a0aeafd64e
# ╠═f68c25f4-af64-4511-bd71-67b4c208fdb0
# ╠═0cc3726e-6d11-4f7c-891e-506666342499
# ╠═56f4879d-5c0b-4fd0-b1e9-6f6d5ad5d3bd
# ╠═74e6b13c-15fd-4c3d-87bc-5c58d2e143c3
# ╠═fa465f25-656d-470c-bd8a-d02e0365b61f
# ╠═6cadb114-1493-4934-80b5-02c5e0f76be5
# ╠═b868a57a-42ae-41c3-be01-ae7bea6d795b
# ╠═fd48e9c6-7331-4dde-8115-829588a92cf2
# ╠═c9bc79b8-c9ac-40b1-872d-1cb3a5c1c126
# ╠═306f88a0-d6bc-469f-afe8-f015246cc141
# ╠═59d671b3-5f26-4dc4-83d2-0a4700eac938
# ╠═5ce5359a-2951-4597-8df1-4f42ea629d9b
# ╠═236ac29b-f3ec-4441-91d8-009d385fdeaf
# ╠═a164a7a0-5e6d-4483-91da-45a30e023519
# ╠═88f8e7b2-5ede-4061-beae-8518cb2174f8
# ╠═05d7d5e4-f32d-4af4-915e-11fe0e73e59c
# ╠═3a74f66b-309e-4c99-a625-0cf85d2415d8
# ╠═e2f47f89-00f4-4d93-a95d-197f0b6f6195
# ╠═52be1d56-9a94-4316-8e53-d531367194ed
# ╠═ba603ed6-9ad7-438e-85d1-ff30681f4b86
# ╠═76209acd-9308-437a-964d-e04d07fb08cf
# ╠═7d736f29-67e5-4b3b-ae90-5b9e7a0a9e47
# ╠═cbf2dc28-fe39-4372-97e1-ceb658a43d8f
# ╠═f228087e-37c7-44da-80c5-6b33bc2168d3
# ╠═4990fbb4-757b-4e6c-8242-89553777abf1
# ╠═0abd2c39-c3ad-4233-ab3e-87b2fed90fd4
# ╠═2e8c9368-fd7b-42de-bd0b-a7896cb72ff8
# ╠═dfb712ea-1011-43b0-b9a3-de1ddb652ebd
# ╠═4dc9f4e3-e415-4d2d-a7ca-657938dbbe68
