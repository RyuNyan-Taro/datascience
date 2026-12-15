### A Pluto.jl notebook ###
# v1.1.1

using Markdown
using InteractiveUtils

# ╔═╡ 85506918-f87e-11f1-a0d3-7da76d9ed444
begin
	using Pkg
	Pkg.activate("../") 
end

# ╔═╡ 47c0cd74-a6df-433d-a4bf-710e0e988a77
begin
	using MLJ
		using PrettyPrinting
end

# ╔═╡ 3b862719-7d3a-461d-adaa-fd552a3f5edd
using Plots

# ╔═╡ bf7c0c48-99d2-44b7-b6f8-87f6ae8a6a39
begin
	X, y = @load_iris
	DecisionTreeClassifier = @load DecisionTreeClassifier pkg=DecisionTree
end

# ╔═╡ ce447877-3d45-4cd5-95f4-0929e5a026c4
dtc = DecisionTreeClassifier()

# ╔═╡ 15d51aa6-8089-4629-9607-a6417d0ae5cc
# ╠═╡ disabled = true
#=╠═╡
r   = range(dtc, :max_depth, lower=1, upper=5)
  ╠═╡ =#

# ╔═╡ 6cbfb17c-dd88-4a2e-b5ee-566b5d53de30
# ╠═╡ disabled = true
#=╠═╡
tm = TunedModel(model=dtc, ranges=[r, ], measure=cross_entropy)
  ╠═╡ =#

# ╔═╡ cb5333dd-3a54-4f74-9ab3-ed5116479936
# ╠═╡ disabled = true
#=╠═╡
m = machine(tm, X, y)
  ╠═╡ =#

# ╔═╡ 05c9dee7-6167-41fa-9e3d-dbfa393b6471
begin
    r   = range(dtc, :max_depth, lower=1, upper=5)
    tm_mis = TunedModel(model=dtc, ranges=r, operation=predict_mode,
                    measure=misclassification_rate)
    m_mis = machine(tm_mis, X, y)
    fit!(m_mis)
    fitted_params(m_mis).best_model.max_depth
    r = report(m_mis)
end

# ╔═╡ b8bae182-bc75-4856-b470-3202b4e28df8
tm = TunedModel(model=dtc, ranges=r, operation=predict_mode,
                measure=misclassification_rate)

# ╔═╡ b09c51bd-ad08-44d9-b08e-c65274975741
m = machine(tm, X, y)

# ╔═╡ c4ca6bcb-df3b-4e45-a180-1f1eccad9ff2
fit!(m)

# ╔═╡ 94354d11-ee17-4382-a5f0-7184a7d5b2d2
fitted_params(m).best_model.max_depth

# ╔═╡ b7bd0fc1-128a-40dc-909e-52a77d3e3c40
fit!(m)

# ╔═╡ 9f2266c5-d7ed-4c94-a510-309b0a500764
fitted_params(m).best_model.max_depth

# ╔═╡ 4faf9761-ac89-4883-a287-3b231319d1fb
plot(m_mis, size=(800, 600))

# ╔═╡ 5d564ba2-8646-450f-bde5-f14512c38274


# ╔═╡ ea58b624-5533-4cb1-914d-b008694e2d88


# ╔═╡ Cell order:
# ╠═85506918-f87e-11f1-a0d3-7da76d9ed444
# ╠═47c0cd74-a6df-433d-a4bf-710e0e988a77
# ╠═bf7c0c48-99d2-44b7-b6f8-87f6ae8a6a39
# ╠═ce447877-3d45-4cd5-95f4-0929e5a026c4
# ╠═15d51aa6-8089-4629-9607-a6417d0ae5cc
# ╠═6cbfb17c-dd88-4a2e-b5ee-566b5d53de30
# ╠═cb5333dd-3a54-4f74-9ab3-ed5116479936
# ╠═c4ca6bcb-df3b-4e45-a180-1f1eccad9ff2
# ╠═94354d11-ee17-4382-a5f0-7184a7d5b2d2
# ╠═b8bae182-bc75-4856-b470-3202b4e28df8
# ╠═b09c51bd-ad08-44d9-b08e-c65274975741
# ╠═b7bd0fc1-128a-40dc-909e-52a77d3e3c40
# ╠═9f2266c5-d7ed-4c94-a510-309b0a500764
# ╠═05c9dee7-6167-41fa-9e3d-dbfa393b6471
# ╠═3b862719-7d3a-461d-adaa-fd552a3f5edd
# ╠═4faf9761-ac89-4883-a287-3b231319d1fb
# ╠═5d564ba2-8646-450f-bde5-f14512c38274
# ╠═ea58b624-5533-4cb1-914d-b008694e2d88
