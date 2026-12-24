### A Pluto.jl notebook ###
# v1.1.2

using Markdown
using InteractiveUtils

# ╔═╡ f680b130-ff68-11f1-b74b-2b2df4174bff
begin
	using Pkg
	Pkg.activate("../")
end

# ╔═╡ 182852e8-aa24-44a6-87a2-dee45bcadfe8
begin
	using MLJ
	import RDatasets: dataset
	using PrettyPrinting
	using Random
end

# ╔═╡ 6719869d-87ce-403c-a772-a8c35e3d3c82
using Plots

# ╔═╡ 34cd1b08-ddf2-43a7-9534-f02d0bdf6e52
Random.seed!(3203)

# ╔═╡ a7e04231-7cf8-429f-9b45-5c9d4b27cc1e
X = randn(20, 2)

# ╔═╡ 222bca14-6021-4084-99dc-f9e90d45efcc
y = vcat(-ones(10), ones(10))

# ╔═╡ 0c02a782-63d4-4088-93a3-6084ffe5cafc
ym1 = y .== -1

# ╔═╡ 37714b62-985c-4dad-a9f2-addfb69c5f76
ym2 = .!ym1

# ╔═╡ 4b1a2232-619c-4541-b83b-b2b00c70c530
begin
	scatter(X[ym1, 1], X[ym1, 2], markershape=:circle, label="y=-1")
	scatter!(X[ym2, 1], X[ym2, 2], markershape=:cross, label="y=1")

	plot!(legend=:bottomright, xlabel="X1", ylabel="X2", title="Scatter Plot", size=((800, 600)))
end

# ╔═╡ 3c7cf85e-32fb-4fd2-aa5b-a3c123d1d7e2
X_tab = MLJ.table(X)

# ╔═╡ 34006e37-acdb-4291-8c49-e22d213e43d9
y_cat = categorical(y)

# ╔═╡ 54661ceb-fe60-4fb1-9569-7f85bfd66996
SVC = @load SVC pkg=LIBSVM

# ╔═╡ aa597d3c-4748-4f54-ba86-4d480f7a4a56
svc_mdl = SVC()

# ╔═╡ 32534afd-bea0-40b2-99ba-680c7d08b00f
svc = machine(svc_mdl, X_tab, y_cat)

# ╔═╡ a11b33be-7947-4be3-920e-8986ddb9db87
fit!(svc)

# ╔═╡ 07cceb9b-2878-4f7f-80d2-5cc83f695d36
begin
	rc = range(svc_mdl, :cost, lower=0.1, upper=10)
	tm = TunedModel(model=svc_mdl, ranges=[rc], tuning=Grid(resolution=10), 
				   resampling=CV(nfolds=3, rng=33), measure=misclassification_rate)
	mtm = machine(tm, X_tab, y_cat)
	fit!(mtm)
end

# ╔═╡ c713fe95-b12e-4c21-841b-337abe8563c9
misclassification_rate(ypred, y_cat)

# ╔═╡ e3e1d44f-b4b6-4c3a-86d8-55ea71ee54d3
misclassification_rate(ypred, y_cat)

# ╔═╡ 77ab431e-4b5d-4ffb-9972-6d36bebb9bee
# ╠═╡ disabled = true
#=╠═╡
ypred = MLJ.predict(svc, X_tab)
  ╠═╡ =#

# ╔═╡ 9304f476-d5de-4cba-8314-dddee4824fa4
ypred = MLJ.predict(mtm, X_tab)

# ╔═╡ Cell order:
# ╠═f680b130-ff68-11f1-b74b-2b2df4174bff
# ╠═182852e8-aa24-44a6-87a2-dee45bcadfe8
# ╠═34cd1b08-ddf2-43a7-9534-f02d0bdf6e52
# ╠═a7e04231-7cf8-429f-9b45-5c9d4b27cc1e
# ╠═222bca14-6021-4084-99dc-f9e90d45efcc
# ╠═6719869d-87ce-403c-a772-a8c35e3d3c82
# ╠═0c02a782-63d4-4088-93a3-6084ffe5cafc
# ╠═37714b62-985c-4dad-a9f2-addfb69c5f76
# ╠═4b1a2232-619c-4541-b83b-b2b00c70c530
# ╠═3c7cf85e-32fb-4fd2-aa5b-a3c123d1d7e2
# ╠═34006e37-acdb-4291-8c49-e22d213e43d9
# ╠═54661ceb-fe60-4fb1-9569-7f85bfd66996
# ╠═aa597d3c-4748-4f54-ba86-4d480f7a4a56
# ╠═32534afd-bea0-40b2-99ba-680c7d08b00f
# ╠═a11b33be-7947-4be3-920e-8986ddb9db87
# ╠═77ab431e-4b5d-4ffb-9972-6d36bebb9bee
# ╠═c713fe95-b12e-4c21-841b-337abe8563c9
# ╠═07cceb9b-2878-4f7f-80d2-5cc83f695d36
# ╠═9304f476-d5de-4cba-8314-dddee4824fa4
# ╠═e3e1d44f-b4b6-4c3a-86d8-55ea71ee54d3
