### A Pluto.jl notebook ###
# v1.1.1

using Markdown
using InteractiveUtils

# ╔═╡ 43b34fde-fb41-11f1-b927-ebd197bbd0b8
begin
	using Pkg
	Pkg.activate("../") 
end

# ╔═╡ f0d435da-0393-46da-a999-5f7cbd4e4e58
begin
	using MLJ
	import StableRNGs.StableRNG
end

# ╔═╡ 17183136-a7ea-4c77-b691-d5f7bd8ebea2
RidgeRegressor = @load RidgeRegressor pkg=MLJLinearModels

# ╔═╡ e295f4ba-5360-44b7-bbcb-b6f208653d3f
X = (
	age = [23, 45, 34, 25, 67], 
	gender = categorical(['m', 'm', 'f', 'm', 'f'])
)

# ╔═╡ ee138f34-bda9-43be-ade0-989184a18ac9
y = Float64[1780, 1940, 1650, 1730, 1680]

# ╔═╡ f848a6f6-8681-414c-8bbc-3be7e10d9c44
schema(X)

# ╔═╡ c2677df2-e9ee-4831-96c3-9910b1399eb3
transformed_target_model = TransformedTargetModel(
	RidgeRegressor(), 
	transformer=UnivariateBoxCoxTransformer()
)

# ╔═╡ b6f1b90d-4ea4-4308-8f28-87948be66c6f
begin
	rng = StableRNG(123)
	Xcont = (x1 = rand(rng, 5), x2 = rand(5))
	mach = machine(transformed_target_model, Xcont, y) |> fit!
	yhat = predict(mach, Xcont)
	mach = machine(RidgeRegressor(), Xcont, y) |> fit!
	yhat - predict(mach, Xcont)
end

# ╔═╡ 51521269-35ae-419b-8394-f4a3d1a3bb8b
pipe = (X -> coerce(X, :age=>Continuous)) |> OneHotEncoder() |> transformed_target_model

# ╔═╡ ea5ec1fd-e64d-46e3-b2fb-cc3f144cb5f9
begin
	pipe.transformed_target_model_deterministic.model.lambda = 10.0
	pipe.one_hot_encoder.drop_last = true
end

# ╔═╡ 4ad128bb-b53c-47ad-b441-75debd2b5e4d
pipe

# ╔═╡ 58c314ad-6d92-454f-80c3-8716306a5105
describe(evaluate(pipe, X, y, resampling=CV(nfolds=3), measure=l1))

# ╔═╡ Cell order:
# ╠═43b34fde-fb41-11f1-b927-ebd197bbd0b8
# ╠═f0d435da-0393-46da-a999-5f7cbd4e4e58
# ╠═17183136-a7ea-4c77-b691-d5f7bd8ebea2
# ╠═e295f4ba-5360-44b7-bbcb-b6f208653d3f
# ╠═ee138f34-bda9-43be-ade0-989184a18ac9
# ╠═f848a6f6-8681-414c-8bbc-3be7e10d9c44
# ╠═c2677df2-e9ee-4831-96c3-9910b1399eb3
# ╠═b6f1b90d-4ea4-4308-8f28-87948be66c6f
# ╠═51521269-35ae-419b-8394-f4a3d1a3bb8b
# ╠═ea5ec1fd-e64d-46e3-b2fb-cc3f144cb5f9
# ╠═4ad128bb-b53c-47ad-b441-75debd2b5e4d
# ╠═58c314ad-6d92-454f-80c3-8716306a5105
