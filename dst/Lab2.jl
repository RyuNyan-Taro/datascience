### A Pluto.jl notebook ###
# v1.1.1

using Markdown
using InteractiveUtils

# ╔═╡ 64219f88-fb9a-11f1-b7a0-f7a9ae7af68f
begin
	using Pkg
	Pkg.activate("../")
end

# ╔═╡ 46930a53-06ad-4339-9d75-fcf8e119f37e
using Statistics, StatsBase

# ╔═╡ f65088ba-a29f-4058-9a5b-602084abaf42
using CSV

# ╔═╡ 83d41aa7-c80c-4783-87cb-81f67f8b956f
using RDatasets

# ╔═╡ 529c17f1-a7e5-47d0-bebe-30b0383d1ce3
using DataFrames

# ╔═╡ 4f74fdc9-9522-4f6d-ad53-eeed36a002ba
begin
	x = [1, 3, 2, 5]
	@show x
	@show length(x)
end

# ╔═╡ 2d962f29-9209-4fbc-acbd-b9ca572593fd
begin
	y = [4, 5, 6, 1]
	z = x .+ y
end

# ╔═╡ b7590417-d743-48db-be7c-c45a82e217eb
# ╠═╡ disabled = true
#=╠═╡
_X = [1 2; 3 4]
  ╠═╡ =#

# ╔═╡ 2172b4fd-1805-4208-92ce-58bf20a0d227
# ╠═╡ disabled = true
#=╠═╡
_X = reshape([1, 2, 3, 4], 2, 2)
  ╠═╡ =#

# ╔═╡ c5fbd553-7173-49bc-988f-c09efb34924c
# ╠═╡ disabled = true
#=╠═╡
_X = reshape([1, 2, 3, 4], 1, 4)
  ╠═╡ =#

# ╔═╡ 66d19f10-99af-4197-b282-f575e9803729
# ╠═╡ disabled = true
#=╠═╡
_X = permutedims(reshape([1, 2, 3, 4], 2, 2))
  ╠═╡ =#

# ╔═╡ b4638e11-1040-46b4-afc5-2a6a626bb64a
_X = reshape([1,2,3,4], 2, 2) |> permutedims

# ╔═╡ 2c573fe0-22ca-493b-b366-8da964f62529
begin
	_x = 4
	@show _x^2
	@show sqrt(_x)
end

# ╔═╡ bf62a3ff-35cd-4027-b413-2c9695866e71
sqrt.([4, 9, 16])

# ╔═╡ 12c47388-25c6-45f9-a070-0d7337b01b6d
sqrt([4, 9, 16])

# ╔═╡ f117f1a0-bf16-4d3b-895f-41c51d5e8c2a
sqrt(missing)

# ╔═╡ e079afa0-fbc5-453f-920c-7e9c5eb07ae9
begin
	__x = randn(1_000)
	_myu = mean(__x)
	_sigma = std(__x)
	@show (_myu, _sigma)
end

# ╔═╡ 77944b98-8f48-4e77-8811-d93c3dd8fcee
X = [1 2; 3 4; 5 6]

# ╔═╡ dbbdf273-525e-4276-92ec-d6024279d059
@show X[1, 2]

# ╔═╡ 5ce3f461-8502-49e7-93a8-ff08f31ba43c
@show X[:, 1]

# ╔═╡ 6c35842a-e458-4b45-8d01-b40d9ca6670f
@show X[1, :]

# ╔═╡ b5e9d7ed-43af-47d7-814b-38c196356747
@show X[[1, 2], [1, 2]]

# ╔═╡ 25a5a142-4774-4943-9f63-c56a94808bff
size(X)

# ╔═╡ 143e5dc4-3f59-4c0d-ae5e-06d61f7fa538
begin
	auto = dataset("ISLR", "Auto")
	first(auto, 3)
	describe(auto)
end

# ╔═╡ 374b2783-e3a5-47bc-8574-764fe62b8929
names(auto)

# ╔═╡ 8e506dd4-b818-4211-aff8-b328bcdc5114
begin
	@show size(auto)
	@show nrow(auto)
	@show ncol(auto)
end

# ╔═╡ 82e78597-2f3c-46ee-8e2b-5761e652070b


# ╔═╡ ce14ef64-f36b-4233-8358-58fbcc511b61


# ╔═╡ Cell order:
# ╠═64219f88-fb9a-11f1-b7a0-f7a9ae7af68f
# ╠═4f74fdc9-9522-4f6d-ad53-eeed36a002ba
# ╠═2d962f29-9209-4fbc-acbd-b9ca572593fd
# ╠═b7590417-d743-48db-be7c-c45a82e217eb
# ╠═2172b4fd-1805-4208-92ce-58bf20a0d227
# ╠═c5fbd553-7173-49bc-988f-c09efb34924c
# ╠═66d19f10-99af-4197-b282-f575e9803729
# ╠═b4638e11-1040-46b4-afc5-2a6a626bb64a
# ╠═2c573fe0-22ca-493b-b366-8da964f62529
# ╠═bf62a3ff-35cd-4027-b413-2c9695866e71
# ╠═12c47388-25c6-45f9-a070-0d7337b01b6d
# ╠═f117f1a0-bf16-4d3b-895f-41c51d5e8c2a
# ╠═46930a53-06ad-4339-9d75-fcf8e119f37e
# ╠═e079afa0-fbc5-453f-920c-7e9c5eb07ae9
# ╠═77944b98-8f48-4e77-8811-d93c3dd8fcee
# ╠═dbbdf273-525e-4276-92ec-d6024279d059
# ╠═5ce3f461-8502-49e7-93a8-ff08f31ba43c
# ╠═6c35842a-e458-4b45-8d01-b40d9ca6670f
# ╠═b5e9d7ed-43af-47d7-814b-38c196356747
# ╠═25a5a142-4774-4943-9f63-c56a94808bff
# ╠═f65088ba-a29f-4058-9a5b-602084abaf42
# ╠═83d41aa7-c80c-4783-87cb-81f67f8b956f
# ╠═529c17f1-a7e5-47d0-bebe-30b0383d1ce3
# ╠═143e5dc4-3f59-4c0d-ae5e-06d61f7fa538
# ╠═374b2783-e3a5-47bc-8574-764fe62b8929
# ╠═8e506dd4-b818-4211-aff8-b328bcdc5114
# ╠═82e78597-2f3c-46ee-8e2b-5761e652070b
# ╠═ce14ef64-f36b-4233-8358-58fbcc511b61
