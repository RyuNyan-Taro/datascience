### A Pluto.jl notebook ###
# v1.1.1

using Markdown
using InteractiveUtils

# ╔═╡ 7e242fbc-fba2-11f1-a350-a18c0376fc67
begin
	using Pkg
	Pkg.activate("../")
end

# ╔═╡ 9d5b7922-06a5-451e-b955-e84688db43f0
using MLJ

# ╔═╡ b67d60e9-8666-43bf-8d54-d4f219679655
using Plots

# ╔═╡ bcfd16bc-b012-4d30-8b67-5be23835e7dd
LinearRegressor = @load LinearRegressor pkg=MLJLinearModels

# ╔═╡ 8ed6aec3-50f1-4d7c-a2aa-f02dfe576f74
begin
	import RDatasets: dataset
	import DataFrames: describe, select, Not, rename!
end

# ╔═╡ b3fe2a17-e6c0-487b-8faf-0d7989342d89
boston = dataset("MASS", "Boston")

# ╔═╡ 4937cb6c-bff9-471c-a19a-f1d14866819c
first(boston, 3)

# ╔═╡ 419e19e8-20af-4e17-be3a-531ebef6c79b
describe(boston, :mean, :std, :eltype)

# ╔═╡ 3c4e606d-368b-4d01-9016-30be45932f26
data = coerce(boston, autotype(boston, :discrete_to_continuous))

# ╔═╡ 860c0837-5b77-432c-95cf-eea5315b796c
begin
	y = data.MedV
	X = select(data, Not(:MedV))
end

# ╔═╡ f3b57429-bde0-4db0-a62d-ec6e79f59cb4
mdl = LinearRegressor()

# ╔═╡ 43b3b2ca-5162-45f5-ac9e-430d157f538f
begin
	X_uni = select(X, :LStat)
	mach_uni = machine(mdl, X_uni, y)
	fit!(mach_uni)
end

# ╔═╡ a3af7b6f-04bc-49cd-a404-2ba57e6e7652
begin
	_fp = fitted_params(mach_uni)
	@show _fp.coefs
	@show _fp.intercept
end

# ╔═╡ 756fcaf2-d283-499f-8cba-ca5df9a0a576
begin
	plot(X.LStat, y, seriestype=:scatter, markershape=:circle, legend=false, size=(800, 600))
	_Xnew = (LStat = collect(range(extrema(X.LStat)..., length=100)),)
	plot!(_Xnew.LStat, MLJ.predict(mach_uni, _Xnew), linewidth=3, color=:orange)
end

# ╔═╡ 1f718114-0ebf-4c4f-a13b-705a4f31ad48
begin
	_mach = machine(mdl, X, y)
	fit!(_mach)
	__fp = fitted_params(_mach)
	_coefs = __fp.coefs
	_intercept = __fp.intercept
	for (name, val) in _coefs
		println("$(rpad(name, 8)): $(round(val, sigdigits=3))")
	end
	println("Intercept: $(round(_intercept, sigdigits=3))")

	_y_hat = MLJ.predict(_mach, X)
	println(round(rms(_y_hat, y), sigdigits=4))

	_res = _y_hat .- y

	plot(_res, line=:stem, linewidth=1, marker=:circle, legend=false, size=((800, 600)))
	hline!([0], linewidth=2, color=:red)

	histogram(_res, normalize=true, size=(800, 600), label="residual")
end

# ╔═╡ 6c430060-a009-49e1-b6d5-ec299a50fbde
X2 = hcat(X, X.LStat .* X.Age)

# ╔═╡ c92d97ff-bbb1-424d-992d-4a58ef8688b3
rename!(X2, :x1 => :interaction)

# ╔═╡ 52cf6a26-69e3-45bf-8e54-5fcf8c791aaf
begin
	_mach_2 = machine(mdl, X2, y)
	fit!(_mach_2)
	_y_hat_intr = MLJ.predict(_mach_2, X2)
	round(rms(_y_hat_intr, y), sigdigits=4) |> println

	X3 = hcat(X.LStat, X.LStat.^2) |> MLJ.table
	_mach_times = machine(mdl, X3, y)
	fit!(_mach_times)
	_y_hat_times = MLJ.predict(_mach_times, X3)
	round(rms(_y_hat_times, y), sigdigits=4) |> println

	_Xnew_times = (LStat = collect(range(extrema(X.LStat)..., length=10)),)
	_Xnew_times = (LStat = _Xnew_times.LStat, LStat2 = _Xnew_times.LStat.^2)

	plot(X.LStat, y, seriestype=:scatter, legend=false)
	plot!(_Xnew_times.LStat, MLJ.predict(_mach_times, _Xnew_times))
end

# ╔═╡ 6566715a-f5c7-4256-841f-16d1cfc3ae75


# ╔═╡ Cell order:
# ╠═7e242fbc-fba2-11f1-a350-a18c0376fc67
# ╠═9d5b7922-06a5-451e-b955-e84688db43f0
# ╠═bcfd16bc-b012-4d30-8b67-5be23835e7dd
# ╠═8ed6aec3-50f1-4d7c-a2aa-f02dfe576f74
# ╠═b3fe2a17-e6c0-487b-8faf-0d7989342d89
# ╠═4937cb6c-bff9-471c-a19a-f1d14866819c
# ╠═419e19e8-20af-4e17-be3a-531ebef6c79b
# ╠═3c4e606d-368b-4d01-9016-30be45932f26
# ╠═860c0837-5b77-432c-95cf-eea5315b796c
# ╠═f3b57429-bde0-4db0-a62d-ec6e79f59cb4
# ╠═43b3b2ca-5162-45f5-ac9e-430d157f538f
# ╠═a3af7b6f-04bc-49cd-a404-2ba57e6e7652
# ╠═b67d60e9-8666-43bf-8d54-d4f219679655
# ╠═756fcaf2-d283-499f-8cba-ca5df9a0a576
# ╠═1f718114-0ebf-4c4f-a13b-705a4f31ad48
# ╠═6c430060-a009-49e1-b6d5-ec299a50fbde
# ╠═c92d97ff-bbb1-424d-992d-4a58ef8688b3
# ╠═52cf6a26-69e3-45bf-8e54-5fcf8c791aaf
# ╠═6566715a-f5c7-4256-841f-16d1cfc3ae75
