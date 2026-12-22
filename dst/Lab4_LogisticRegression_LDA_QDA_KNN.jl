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

# ╔═╡ 64664213-fadb-4f26-80c2-9e81d9c58f37
begin
	cm_cor = countmap(y_cor)
	categories, vals = collect(keys(cm_cor)), collect(values(cm_cor))
	Plots.bar(categories, vals, title="Bar Chart Example", legend=false)
	ylabel!("NUmber of occurrences")
end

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

# ╔═╡ abb9e652-3d59-4e1d-8a57-5927fa36da21
fit!(classif, rows=train)

# ╔═╡ b71c38fc-3f8d-4ce0-931a-c6e1f701609b
fit!(classif, rows=train)

# ╔═╡ b15cb6ac-3d34-4718-a05b-5ca86eac9f5a
fit!(classif, rows=train)

# ╔═╡ c3111e7b-4c79-4518-8f9d-8ab947645c84
cross_entropy(y_hat, y) |> mean |> r3

# ╔═╡ ce39d337-5579-4d14-8304-c68fa79df6c0
misclassification_rate(y_hat, y) |> r3

# ╔═╡ 6934e4fd-7794-494c-a53a-7f53af61d7cc
cm = confusion_matrix(y_hat, y)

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

# ╔═╡ 6b9ca3ad-6944-4531-8e89-728fadc75fb6


# ╔═╡ 8beb358c-5dec-4566-bc1c-edc8b668593a
# ╠═╡ disabled = true
#=╠═╡
classif = machine(BayesianLDA(), X3, y)
  ╠═╡ =#

# ╔═╡ b77d901e-4eb6-4925-a604-2271d25b8a6c
y_hat = predict_mode(classif, rows=test)

# ╔═╡ 03622486-85f1-402a-8676-a20bfdc9ae29
# ╠═╡ disabled = true
#=╠═╡
y_hat = predict_mode(classif, rows=test)
  ╠═╡ =#

# ╔═╡ 971cfb4d-71a0-41b4-a954-f644a1187924
classif = machine(LDA(dist=CosineDist()),  X3, y)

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
# ╠═6b9ca3ad-6944-4531-8e89-728fadc75fb6
