### A Pluto.jl notebook ###
# v1.1.1

using Markdown
using InteractiveUtils

# ╔═╡ 036938cb-3aa6-4fb7-b192-08cdd89cc1b1
begin
	using Pkg
	Pkg.activate("../") 
end

# ╔═╡ 9004385a-f87c-11f1-815d-4b6dfa398e93
begin
	using MLJ
	using PrettyPrinting
end

# ╔═╡ 226eda8a-72f9-45fa-8c5c-02e6ca420ee9
begin
	X, y = @load_iris
	DecisionTreeClassifier = @load DecisionTreeClassifier pkg=DecisionTree
end

# ╔═╡ 60fc4a0c-57c1-4d3d-9424-3444586ec682
dtc = DecisionTreeClassifier()

# ╔═╡ d7044f1c-4015-4328-a418-5dc760182579
tm = TunedModel(model=dtc, ranges=[r, ], measure=cross_entropy)

# ╔═╡ 58f4dfd9-b41e-4fee-b95b-58f916907d11
m = machine(tm, X, y)

# ╔═╡ 36adfa35-c95a-466f-a05b-846182874ddf
fit!(m)

# ╔═╡ 533c1f39-3456-4dee-badd-d31328357caa
fitted_params(m).best_model.max_depth

# ╔═╡ c701bbc6-7345-4d93-9026-2ea5b0074b49
fit!(m_misrate)

# ╔═╡ ec0bb6b9-5e3b-4c83-9d32-e32833b69985
fitted_params(m_misrate).best_model.max_depth

# ╔═╡ abb2a03e-5f65-45e6-80a0-32dc8299b4b9
fit!(m_misrate)

# ╔═╡ fb67ebc5-5de9-4faa-800c-22819e1e0733
# ╠═╡ disabled = true
#=╠═╡
r = range(dtc, :max_depth, lower=1, upper=5)
  ╠═╡ =#

# ╔═╡ dd42f69d-f14a-48c7-9b29-914aecbec892
# ╠═╡ disabled = true
#=╠═╡
m_misrate = machine(tm, X, y)
  ╠═╡ =#

# ╔═╡ 858c6859-9d73-437f-a0a5-2aa929e01e80
tm_misrate = TunedModel(model=dtc, ranges=r, operation=predict_mode, 
				   measure=misclassification_rate)

# ╔═╡ 565ff157-93d3-47b8-8fd6-ca21a55b8b7d
# ╠═╡ disabled = true
#=╠═╡

	tm_misrate = TunedModel(model=dtc, ranges=r, operation=predict_mode, 
				   measure=misclassification_rate)
  ╠═╡ =#

# ╔═╡ e0cb36eb-d63a-4016-91cc-e8e474d6346e
r = report(m_misrate)

# ╔═╡ ee3f9a2e-fd2e-43b9-a059-211af5949615
m_misrate = machine(tm_misrate, X, y)

# ╔═╡ Cell order:
# ╠═036938cb-3aa6-4fb7-b192-08cdd89cc1b1
# ╠═9004385a-f87c-11f1-815d-4b6dfa398e93
# ╠═226eda8a-72f9-45fa-8c5c-02e6ca420ee9
# ╠═60fc4a0c-57c1-4d3d-9424-3444586ec682
# ╠═fb67ebc5-5de9-4faa-800c-22819e1e0733
# ╠═d7044f1c-4015-4328-a418-5dc760182579
# ╠═58f4dfd9-b41e-4fee-b95b-58f916907d11
# ╠═36adfa35-c95a-466f-a05b-846182874ddf
# ╠═533c1f39-3456-4dee-badd-d31328357caa
# ╠═565ff157-93d3-47b8-8fd6-ca21a55b8b7d
# ╠═dd42f69d-f14a-48c7-9b29-914aecbec892
# ╠═c701bbc6-7345-4d93-9026-2ea5b0074b49
# ╠═ec0bb6b9-5e3b-4c83-9d32-e32833b69985
# ╠═858c6859-9d73-437f-a0a5-2aa929e01e80
# ╠═ee3f9a2e-fd2e-43b9-a059-211af5949615
# ╠═abb2a03e-5f65-45e6-80a0-32dc8299b4b9
# ╠═e0cb36eb-d63a-4016-91cc-e8e474d6346e
