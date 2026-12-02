### A Pluto.jl notebook ###
# v1.1.0

using Markdown
using InteractiveUtils

# ╔═╡ d4a31730-ee3e-11f1-82a2-c77b8a71940b
md"[Metaprogramming](https://docs.julialang.org/en/v1/manual/metaprogramming/#Symbols)"

# ╔═╡ f59c0704-d20f-4bf3-917a-753d6937eaa8
prog = "1 + 1"

# ╔═╡ f76025c7-98c6-4de3-8b53-a6e2e79ae90d
prog


# ╔═╡ a3f2465f-357d-4956-a546-523e793cb8e6
ex1 = Meta.parse(prog)

# ╔═╡ 3dcc0c91-3b37-48f1-8c96-fed82a344c50
typeof(ex1)

# ╔═╡ 00b0cf20-789d-40ea-8d88-32e217d2be03
ex1.head

# ╔═╡ 54adbb11-2d24-40cd-b9ef-ea87743dd91c
ex1.args

# ╔═╡ c617462c-c7fe-4aca-a08a-4a591b2c5c21
ex2 = Expr(:call, :+, 1, 1)

# ╔═╡ cbae07c2-93e3-48cd-ab3b-e5392205a9f0
ex1 == ex2

# ╔═╡ b5a5226b-51b9-4726-816c-ea75e69c2605
dump(ex2)

# ╔═╡ 7c5d2c7d-4cc3-48ab-94af-008617dccf02
ex3 = Meta.parse("(4 + 4) / 2")

# ╔═╡ 20b0541a-1585-4f25-b46c-34e38b766d42
Meta.show_sexpr(ex3)

# ╔═╡ 985c0ac8-5a38-4bfa-b366-14b2f6c5d30f
dump(ex3)

# ╔═╡ 9bcce685-d1dc-49e6-be7a-00e16a2f84cc
s = :foo

# ╔═╡ 74048587-1325-4c0e-b87e-616a17bb9183
typeof(s)

# ╔═╡ ca8ac17c-8b44-4750-a481-6ebb64d4c8d8
:foo === Symbol("foo")

# ╔═╡ f03776bf-c8cb-4a7b-9d2b-5649af52a04f
:foo == Symbol("foo")

# ╔═╡ 64c6ea27-edd8-47de-b036-6453e9d59858
Symbol("1foo")

# ╔═╡ cca868ac-9e98-4f86-8aac-b20ad60b0ccc
Symbol("func", 10)

# ╔═╡ 0ef03a51-e199-4140-9fec-583414fa7132
Symbol(:var, '_', "sym")

# ╔═╡ 1c73b1cf-a999-4f0a-9312-6721dac923fa
ex = :(a+b*c+1)

# ╔═╡ 7aad0d40-ac8c-4e62-85b7-e6e8107d358d
typeof(ex)

# ╔═╡ 00762108-5e92-4187-ab72-8ad0470c4df8


# ╔═╡ 00000000-0000-0000-0000-000000000001
PLUTO_PROJECT_TOML_CONTENTS = """
[deps]
"""

# ╔═╡ 00000000-0000-0000-0000-000000000002
PLUTO_MANIFEST_TOML_CONTENTS = """
# This file is machine-generated - editing it directly is not advised

julia_version = "1.13.3"
manifest_format = "2.1"
project_hash = "71853c6197a6a7f222db0f1978c7cb232b87c5ee"

[deps]
"""

# ╔═╡ Cell order:
# ╟─d4a31730-ee3e-11f1-82a2-c77b8a71940b
# ╠═f59c0704-d20f-4bf3-917a-753d6937eaa8
# ╠═f76025c7-98c6-4de3-8b53-a6e2e79ae90d
# ╠═a3f2465f-357d-4956-a546-523e793cb8e6
# ╠═3dcc0c91-3b37-48f1-8c96-fed82a344c50
# ╠═00b0cf20-789d-40ea-8d88-32e217d2be03
# ╠═54adbb11-2d24-40cd-b9ef-ea87743dd91c
# ╠═c617462c-c7fe-4aca-a08a-4a591b2c5c21
# ╠═cbae07c2-93e3-48cd-ab3b-e5392205a9f0
# ╠═b5a5226b-51b9-4726-816c-ea75e69c2605
# ╠═7c5d2c7d-4cc3-48ab-94af-008617dccf02
# ╠═20b0541a-1585-4f25-b46c-34e38b766d42
# ╠═985c0ac8-5a38-4bfa-b366-14b2f6c5d30f
# ╠═9bcce685-d1dc-49e6-be7a-00e16a2f84cc
# ╠═74048587-1325-4c0e-b87e-616a17bb9183
# ╠═ca8ac17c-8b44-4750-a481-6ebb64d4c8d8
# ╠═f03776bf-c8cb-4a7b-9d2b-5649af52a04f
# ╠═64c6ea27-edd8-47de-b036-6453e9d59858
# ╠═cca868ac-9e98-4f86-8aac-b20ad60b0ccc
# ╠═0ef03a51-e199-4140-9fec-583414fa7132
# ╠═1c73b1cf-a999-4f0a-9312-6721dac923fa
# ╠═7aad0d40-ac8c-4e62-85b7-e6e8107d358d
# ╠═00762108-5e92-4187-ab72-8ad0470c4df8
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
