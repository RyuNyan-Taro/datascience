### A Pluto.jl notebook ###
# v1.1.2

using Markdown
using InteractiveUtils

# ╔═╡ 3070cbdc-0662-11f2-ae61-093e1abe17f3
begin
	using Pkg
	Pkg.activate("../")
end

# ╔═╡ fd30dbbb-85cb-4a02-a2f4-3c925c125aa2
begin
	using MLJ
	using StatsBase
	using Random
	using Plots
	import DataFrames
	import StableRNGs.StableRNG
end

# ╔═╡ d13fb8b3-90b5-400a-8223-6acebd45e142
begin
	X, y = @load_crabs
	X = DataFrames.DataFrame(X)
end

# ╔═╡ c16214aa-65a6-489a-8d40-ed79900af269
begin
	@show size(X)
	@show y[1:3]
	first(X, 3)
end

# ╔═╡ eca37672-6250-4fe8-9139-7380decb0a9b
schema(X)

# ╔═╡ 77869061-bff0-4d78-b352-3872950ff8b9
levels(y)

# ╔═╡ 1dfeca02-e7eb-469c-815b-d4ea70c5be5f
train, test = partition(collect(eachindex(y)), 0.70, rng=StableRNG(123))

# ╔═╡ b3f81dbb-c43d-4262-b2b1-2acea5f6b0f4
XGBC = @load XGBoostClassifier

# ╔═╡ b2bdc6c9-ba57-4980-b002-f9072194def9
xgb_model = XGBC()

# ╔═╡ ecd8a482-d22a-4196-a15a-2e00ea1ed6cf
countmap(y[train])

# ╔═╡ 89e54b95-9985-444e-bc7a-8b0ddca18e3f
xgb = XGBC()

# ╔═╡ c4181b04-3651-4d94-ac5e-1de835403066
r = range(xgb, :num_round, lower=50, upper=500)

# ╔═╡ 65010ff2-6322-4df9-be60-27187d7c9118
xgb.num_round=300

# ╔═╡ 4f6b8591-bd27-491b-94d2-b49684e7e709
xgb.gamma=3.8

# ╔═╡ a607ea50-e9fb-4cc0-8469-9294ac9bb101
fit!(mach, rows=train)

# ╔═╡ badea823-a0e3-40bd-8d9c-186524344ed9
plot(mach)

# ╔═╡ 8e5fa480-6c37-4295-bdaa-ab1f1fb6cced
begin
	best_model = fitted_params(mach).best_model
	@show best_model.max_depth
	@show best_model.min_child_weight
end

# ╔═╡ 71e8765a-fec8-4e15-9943-c8f2bfd162d7
begin
	plot(curve.parameter_values, curve.measurements)
	xlabel!("Number of rounds", fonrsize=14)
	ylabel!("Brier loss", fontsize=14)
end

# ╔═╡ cdb710ef-4310-482e-91cb-fe0a4d15c8bc
begin
	plot(curve.parameter_values, curve.measurements)
	xlabel!("gamma", fontsize=14)
	ylabel!("Brier loss", fontsize=14)
end

# ╔═╡ a77b16fd-6ab8-4cdb-9cd1-81f32e82c70b
fit!(mach, rows=train)

# ╔═╡ 17cf2270-3443-470e-be0e-1b6f6f4edb6a
plot(mach)

# ╔═╡ 28628c48-00fa-4ed2-9b44-11f93c865d8f
@show fitted_params(mach).best_model.subsample

# ╔═╡ 4b6af775-3ebe-440d-84dd-d01550201dd6
@show fitted_params(mach).best_model.colsample_bytree

# ╔═╡ f67ca9e2-4a82-4a50-a0c7-b594e3d16b24
y_hat = predict_mode(mach, rows=test)

# ╔═╡ 2627d1b5-a383-40fb-bfc0-d8095e0ff07b
round(accuracy(y_hat, y[test]), sigdigits=3)

# ╔═╡ 8b4438bc-7ca4-4749-bdb7-6eadfd8d376c
# ╠═╡ disabled = true
#=╠═╡
mach = machine(tuned_model, X, y)
  ╠═╡ =#

# ╔═╡ 35090063-58f0-4d62-9f22-e363b3511539
curve = learning_curve(
	mach, 
	range=range(xgb, :gamma, lower=0, upper=10)
)

# ╔═╡ f3ce1578-b088-4f06-ac87-d7f5b37db3c7
mach = machine(tuned_model, X, y)

# ╔═╡ a26868a9-443a-4b15-bee2-f99c37a0114c
r2 = range(xgb, :colsample_bytree, lower=0.6, upper=1.0)

# ╔═╡ f07d991f-31da-4ed2-8d3d-91de027299cf
# ╠═╡ disabled = true
#=╠═╡
curve = learning_curve(
	mach, 
	range=r, 
	resolution=50, 
	measure=brier_loss
)
  ╠═╡ =#

# ╔═╡ 7933b760-767b-434d-aa4c-86178001b19f
# ╠═╡ disabled = true
#=╠═╡
tuned_model = TunedModel(
	xgb, 
	tuning=Grid(resolution=8), 
	resampling=CV(rng=11), 
	ranges=[r1, r2], 
	measure=brier_loss
)
  ╠═╡ =#

# ╔═╡ 929caabd-eea6-46b7-927c-179c8e91038d
r1 = range(xgb, :subsample, lower=0.6, upper=1.0)

# ╔═╡ ed3cfd88-62e3-45bc-869f-5464f4e077ba
# ╠═╡ disabled = true
#=╠═╡
mach = machine(xgb, X, y)
  ╠═╡ =#

# ╔═╡ 0c465d1b-8f36-4aad-b054-6b9d807673ce
# ╠═╡ disabled = true
#=╠═╡
r1 = range(xgb, :max_depth, lower=3, upper=10)
  ╠═╡ =#

# ╔═╡ 84ccb0f9-075f-4903-9f14-d277e1e8671d
# ╠═╡ disabled = true
#=╠═╡
mach = machine(xgb, X, y)
  ╠═╡ =#

# ╔═╡ dc231d6e-361b-4ee8-bd9a-0e554bfd524c
# ╠═╡ disabled = true
#=╠═╡
r2 = range(xgb, :min_child_weight, lower=0, upper=5)
  ╠═╡ =#

# ╔═╡ 4348a7e7-33b2-448a-8435-058dbc60e50b
tuned_model = TunedModel(
	xgb, 
	tuning=Grid(resolution=8), 
	resampling=CV(rng=234), 
	ranges=[r1, r2], 
	measure=brier_loss
)

# ╔═╡ Cell order:
# ╠═3070cbdc-0662-11f2-ae61-093e1abe17f3
# ╠═fd30dbbb-85cb-4a02-a2f4-3c925c125aa2
# ╠═d13fb8b3-90b5-400a-8223-6acebd45e142
# ╠═c16214aa-65a6-489a-8d40-ed79900af269
# ╠═eca37672-6250-4fe8-9139-7380decb0a9b
# ╠═77869061-bff0-4d78-b352-3872950ff8b9
# ╠═1dfeca02-e7eb-469c-815b-d4ea70c5be5f
# ╠═b3f81dbb-c43d-4262-b2b1-2acea5f6b0f4
# ╠═b2bdc6c9-ba57-4980-b002-f9072194def9
# ╠═ecd8a482-d22a-4196-a15a-2e00ea1ed6cf
# ╠═89e54b95-9985-444e-bc7a-8b0ddca18e3f
# ╠═ed3cfd88-62e3-45bc-869f-5464f4e077ba
# ╠═c4181b04-3651-4d94-ac5e-1de835403066
# ╠═f07d991f-31da-4ed2-8d3d-91de027299cf
# ╠═71e8765a-fec8-4e15-9943-c8f2bfd162d7
# ╠═65010ff2-6322-4df9-be60-27187d7c9118
# ╠═0c465d1b-8f36-4aad-b054-6b9d807673ce
# ╠═dc231d6e-361b-4ee8-bd9a-0e554bfd524c
# ╠═7933b760-767b-434d-aa4c-86178001b19f
# ╠═8b4438bc-7ca4-4749-bdb7-6eadfd8d376c
# ╠═a607ea50-e9fb-4cc0-8469-9294ac9bb101
# ╠═badea823-a0e3-40bd-8d9c-186524344ed9
# ╠═8e5fa480-6c37-4295-bdaa-ab1f1fb6cced
# ╠═84ccb0f9-075f-4903-9f14-d277e1e8671d
# ╠═35090063-58f0-4d62-9f22-e363b3511539
# ╠═cdb710ef-4310-482e-91cb-fe0a4d15c8bc
# ╠═4f6b8591-bd27-491b-94d2-b49684e7e709
# ╠═929caabd-eea6-46b7-927c-179c8e91038d
# ╠═a26868a9-443a-4b15-bee2-f99c37a0114c
# ╠═4348a7e7-33b2-448a-8435-058dbc60e50b
# ╠═f3ce1578-b088-4f06-ac87-d7f5b37db3c7
# ╠═a77b16fd-6ab8-4cdb-9cd1-81f32e82c70b
# ╠═17cf2270-3443-470e-be0e-1b6f6f4edb6a
# ╠═28628c48-00fa-4ed2-9b44-11f93c865d8f
# ╠═4b6af775-3ebe-440d-84dd-d01550201dd6
# ╠═f67ca9e2-4a82-4a50-a0c7-b594e3d16b24
# ╠═2627d1b5-a383-40fb-bfc0-d8095e0ff07b
