### A Pluto.jl notebook ###
# v1.1.2

using Markdown
using InteractiveUtils

# ╔═╡ 12c7f5ce-ff5f-11f1-9349-0507b84b5095
begin
	using Pkg
	Pkg.activate("../")
end

# ╔═╡ 7de430d7-d1c1-4d89-9b12-fb06ac338ad7
begin
	using MLJ
	import RDatasets: dataset
	using PrettyPrinting
	import DataFrames: DataFrame, select, Not
end

# ╔═╡ 06eb1208-f01f-4afd-99ee-b4b7b479e714
begin
	DTC = @load DecisionTreeClassifier pkg=DecisionTree
	carseats = dataset("ISLR", "Carseats")
	first(carseats, 3) |> pretty
end

# ╔═╡ e72452b3-bf02-4ea0-af8c-b3c5cd411960
begin
	High = ifelse.(carseats.Sales .<= 8, "No", "Yes") |> categorical;
	carseats[!, :High] = High;
end

# ╔═╡ 0eb60323-c146-41e4-985b-64638a3712b6
first(carseats, 10) |> pretty

# ╔═╡ 6f36fbf0-54c7-4688-bf09-dbc82be28573
X = select(carseats, Not([:Sales, :High]))

# ╔═╡ a150044e-a289-474c-b570-0220091d7065
y = carseats.High

# ╔═╡ e58ba359-b0b7-432c-a11e-b8cb04a3530b
HotTreeClf = OneHotEncoder() |> DTC()

# ╔═╡ dc967595-c78c-4943-96bc-350cda9a351e
mdl = HotTreeClf

# ╔═╡ 0b3fcebc-9f6a-4dac-bb37-1c9797d2302e
mach = machine(mdl, X, y)

# ╔═╡ 8ae85930-d5ba-40f4-b27e-6851af3f5498
fit!(mach)

# ╔═╡ 4023e9c6-cc1e-498e-aea2-900a8dfab39d
eachindex(y)

# ╔═╡ b0a044d6-5c23-4fbf-a467-3e09fad15d83
train, test = partition(eachindex(y), 0.5, shuffle=true, rng=333)

# ╔═╡ b574663f-3bd1-4c8c-bf36-9aeaebc3ba2b
fit!(mach, rows=train)

# ╔═╡ 4b97c740-1bb5-4cf1-aaa4-af2de155717e
y_pred = predict_mode(mach, rows=test)

# ╔═╡ cc54bd45-fd43-477d-ab4a-2b63b7f41672
misclassification_rate(y_pred, y[test])

# ╔═╡ 7d58e7a4-1152-4db2-97ba-f20b6c44a09f
r_mpi = range(mdl, :(decision_tree_classifier.max_depth), lower=1, upper=10)

# ╔═╡ 0821407a-4e23-4132-96c8-d89d977982bb
r_msl = range(mdl, :(decision_tree_classifier.min_samples_leaf), lower=1, upper=50)

# ╔═╡ b162fef8-bdf2-4869-ae93-b874cdb1e137
r_mss = range(mdl, :(decision_tree_classifier.min_samples_split), lower=1, upper=20)

# ╔═╡ b8e38e62-e79f-4503-a090-5d0cc633fd99
mdl.decision_tree_classifier

# ╔═╡ 691dc73c-a65d-446b-91e7-bd045d927184
md"# Decision Tree Regressor"

# ╔═╡ ec9fd2ba-8ec6-40f3-906f-ac1689143893
DTR = @load DecisionTreeRegressor pkg=DecisionTree

# ╔═╡ 217a28fd-95e0-4b92-a941-06e57ce1e2a6
boston = dataset("MASS", "Boston")

# ╔═╡ ca496f7d-f146-498d-90fc-74a2a762aa76
y_bos, X_bos = unpack(boston, ==(:MedV))

# ╔═╡ 35c6ebac-35d5-4955-aae4-617ba62ed788
train_bos, test_bos = partition(eachindex(y), 0.5, shuffle=true, rng=551)

# ╔═╡ 87621eff-1b84-44c3-88bf-795c1474a890
scitype(X)

# ╔═╡ 419f63c5-ba08-4133-b933-b186b95b2b8c
X_bos_coe = coerce(X_bos, autotype(X, rules=(:discrete_to_continuous,)))

# ╔═╡ 7ca1026a-cbe6-4246-a5ce-86c715ac3a81
dtr_model = DTR()

# ╔═╡ 016a582a-d12c-4497-b3d4-e7ce802fb9c6
dtr = machine(dtr_model, X_bos_coe, y_bos)

# ╔═╡ 2eff03b5-d9d9-45cf-8791-c31428ee30ed
fit!(dtr, rows=train_bos)

# ╔═╡ 3bdaf19c-1042-42ba-ac63-24fdc2b1d8d0
r_depth = range(dtr_model, :max_depth, lower=2, upper=20)

# ╔═╡ b34cf8a2-6e44-43c6-b25d-f5475b2f0315
fitted_params(mtm).best_

# ╔═╡ e95d29a6-9641-4bfc-95cb-a90313fbe4b3
fit!(mtm, rows=train)

# ╔═╡ 1beeeb87-36f2-4579-a129-cc0f0e3ed0d6
fitted_params(mtm).best_model.decision_tree_classifier

# ╔═╡ b39a4427-4699-45d3-9710-eee42bb5e766
fit!(mtm, rows=train_bos)

# ╔═╡ 2f50db4e-f519-41ba-83ec-402007f94ac1
md"# Random Forest"

# ╔═╡ a1ea7832-a68c-4bf7-8d5b-0cae399cd006
RFR = @load RandomForestRegressor pkg=MLJScikitLearnInterface

# ╔═╡ 70da07af-e5e6-4837-a099-6df3f21d2818
rf_mdl = RFR()

# ╔═╡ 2de9e87a-342e-4ae9-89cf-762d6f63cab9
rf = machine(rf_mdl, X_bos_coe, y_bos)

# ╔═╡ f7cf9132-1f7d-4e25-a2ce-fe953a9a95d9
fit!(rf, rows=train_bos)

# ╔═╡ 8e55507f-345e-4b4d-8b76-88adb0eadca8
XGBR = @load XGBoostRegressor

# ╔═╡ 2cb5a8c3-7dea-44d7-b1ea-e66d7b4cce05
xgb_mdl = XGBR(num_round=10, max_depth=10)

# ╔═╡ 697abb0c-9c1a-4279-a465-829327ea86e9
xgb = machine(xgb_mdl, X_bos_coe, y_bos, scitype_check_level=0)

# ╔═╡ efbaa245-e806-492d-8965-92b570c1b70d
fit!(xgb, rows=train_bos)

# ╔═╡ 3e1814c4-38cc-43aa-bed0-9aedc73dbaa8
misclassification_rate(ypred, y)

# ╔═╡ c844b442-7bf4-4c47-bc3d-cba231f93b2f
misclassification_rate(ypred, y[test])

# ╔═╡ 00026018-652f-427d-ac8a-5116eb4f4bf9
round(rms(ypred, y_bos[test_bos]), sigdigits=3)

# ╔═╡ 6dcc8513-9683-452f-9dc1-e40f3558f574
round(rms(ypred, y_bos[test_bos]), sigdigits=3)

# ╔═╡ 80263033-76e4-48ab-9e39-b839046e7c1b
round(mape(ypred, y_bos[test_bos]), sigdigits=3)

# ╔═╡ 46bf1845-6f45-4a0d-aa3b-174b3bcb7fcf
round(rms(ypred, y_bos[test_bos]), sigdigits=3)

# ╔═╡ e1224e76-90fb-45c0-9c67-0595a80be40a
# ╠═╡ disabled = true
#=╠═╡
mtm = machine(tm, X, y)
  ╠═╡ =#

# ╔═╡ c759a633-3b99-488a-8758-a1be99994939
# ╠═╡ disabled = true
#=╠═╡
ypred = MLJ.predict(rf, rows=test_bos)
  ╠═╡ =#

# ╔═╡ 0d1f56db-0bb9-4797-bc14-24783d23c868
ypred = MLJ.predict(xgb, rows=test_bos)

# ╔═╡ 371e5bdb-5d27-4fc9-8b39-90b8ebab15dc
# ╠═╡ disabled = true
#=╠═╡
ypred = MLJ.predict(dtr, rows=test_bos)
  ╠═╡ =#

# ╔═╡ 1cbb7bc8-97d7-4893-a731-0a21bf5f1a0e
mtm = machine(tm, X_bos_coe, y_bos)

# ╔═╡ b172b11b-d888-4472-80fa-26f75c05939c
# ╠═╡ disabled = true
#=╠═╡
ypred = predict_mode(mtm, rows=test)
  ╠═╡ =#

# ╔═╡ acd84057-8ffa-4fdc-acd5-9079271c65e2
# ╠═╡ disabled = true
#=╠═╡
ypred = MLJ.predict(mtm, rows=test_bos)
  ╠═╡ =#

# ╔═╡ bf3abfa8-672b-44b8-8b43-0453ec9eaea2
# ╠═╡ disabled = true
#=╠═╡
tm = TunedModel(
	model=mdl, 
	ranges=[r_mpi, r_msl, r_mss],
	tuning=Grid(resolution=16),
	resampling=CV(nfolds=5, rng=112),
	operation=predict_mode, 
	measure=misclassification_rate
)
  ╠═╡ =#

# ╔═╡ 18fdea8f-a6c5-4d9b-a473-d2de004b5e94
tm = TunedModel(
	model=dtr_model, 
	ranges=[r_depth],
	tuning=Grid(resolution=10), 
	resampling=CV(nfolds=5, rng=1254),
	measure=rms
)

# ╔═╡ 3912865d-913f-4fbd-8186-ba614ce01dd7
# ╠═╡ disabled = true
#=╠═╡
ypred = predict_mode(mach, X)
  ╠═╡ =#

# ╔═╡ Cell order:
# ╠═12c7f5ce-ff5f-11f1-9349-0507b84b5095
# ╠═7de430d7-d1c1-4d89-9b12-fb06ac338ad7
# ╠═06eb1208-f01f-4afd-99ee-b4b7b479e714
# ╠═e72452b3-bf02-4ea0-af8c-b3c5cd411960
# ╠═0eb60323-c146-41e4-985b-64638a3712b6
# ╠═6f36fbf0-54c7-4688-bf09-dbc82be28573
# ╠═a150044e-a289-474c-b570-0220091d7065
# ╠═e58ba359-b0b7-432c-a11e-b8cb04a3530b
# ╠═dc967595-c78c-4943-96bc-350cda9a351e
# ╠═0b3fcebc-9f6a-4dac-bb37-1c9797d2302e
# ╠═8ae85930-d5ba-40f4-b27e-6851af3f5498
# ╠═3912865d-913f-4fbd-8186-ba614ce01dd7
# ╠═3e1814c4-38cc-43aa-bed0-9aedc73dbaa8
# ╠═4023e9c6-cc1e-498e-aea2-900a8dfab39d
# ╠═b0a044d6-5c23-4fbf-a467-3e09fad15d83
# ╠═b574663f-3bd1-4c8c-bf36-9aeaebc3ba2b
# ╠═4b97c740-1bb5-4cf1-aaa4-af2de155717e
# ╠═cc54bd45-fd43-477d-ab4a-2b63b7f41672
# ╠═b34cf8a2-6e44-43c6-b25d-f5475b2f0315
# ╠═7d58e7a4-1152-4db2-97ba-f20b6c44a09f
# ╠═0821407a-4e23-4132-96c8-d89d977982bb
# ╠═b162fef8-bdf2-4869-ae93-b874cdb1e137
# ╠═b8e38e62-e79f-4503-a090-5d0cc633fd99
# ╠═bf3abfa8-672b-44b8-8b43-0453ec9eaea2
# ╠═e1224e76-90fb-45c0-9c67-0595a80be40a
# ╠═e95d29a6-9641-4bfc-95cb-a90313fbe4b3
# ╠═b172b11b-d888-4472-80fa-26f75c05939c
# ╠═c844b442-7bf4-4c47-bc3d-cba231f93b2f
# ╠═1beeeb87-36f2-4579-a129-cc0f0e3ed0d6
# ╟─691dc73c-a65d-446b-91e7-bd045d927184
# ╠═ec9fd2ba-8ec6-40f3-906f-ac1689143893
# ╠═217a28fd-95e0-4b92-a941-06e57ce1e2a6
# ╠═ca496f7d-f146-498d-90fc-74a2a762aa76
# ╠═35c6ebac-35d5-4955-aae4-617ba62ed788
# ╠═87621eff-1b84-44c3-88bf-795c1474a890
# ╠═419f63c5-ba08-4133-b933-b186b95b2b8c
# ╠═7ca1026a-cbe6-4246-a5ce-86c715ac3a81
# ╠═016a582a-d12c-4497-b3d4-e7ce802fb9c6
# ╠═2eff03b5-d9d9-45cf-8791-c31428ee30ed
# ╠═371e5bdb-5d27-4fc9-8b39-90b8ebab15dc
# ╠═00026018-652f-427d-ac8a-5116eb4f4bf9
# ╠═3bdaf19c-1042-42ba-ac63-24fdc2b1d8d0
# ╠═18fdea8f-a6c5-4d9b-a473-d2de004b5e94
# ╠═1cbb7bc8-97d7-4893-a731-0a21bf5f1a0e
# ╠═b39a4427-4699-45d3-9710-eee42bb5e766
# ╠═acd84057-8ffa-4fdc-acd5-9079271c65e2
# ╠═6dcc8513-9683-452f-9dc1-e40f3558f574
# ╟─2f50db4e-f519-41ba-83ec-402007f94ac1
# ╠═a1ea7832-a68c-4bf7-8d5b-0cae399cd006
# ╠═70da07af-e5e6-4837-a099-6df3f21d2818
# ╠═2de9e87a-342e-4ae9-89cf-762d6f63cab9
# ╠═f7cf9132-1f7d-4e25-a2ce-fe953a9a95d9
# ╠═c759a633-3b99-488a-8758-a1be99994939
# ╠═80263033-76e4-48ab-9e39-b839046e7c1b
# ╠═8e55507f-345e-4b4d-8b76-88adb0eadca8
# ╠═2cb5a8c3-7dea-44d7-b1ea-e66d7b4cce05
# ╠═697abb0c-9c1a-4279-a465-829327ea86e9
# ╠═efbaa245-e806-492d-8965-92b570c1b70d
# ╠═0d1f56db-0bb9-4797-bc14-24783d23c868
# ╠═46bf1845-6f45-4a0d-aa3b-174b3bcb7fcf
