### A Pluto.jl notebook ###
# v1.1.2

using Markdown
using InteractiveUtils

# ╔═╡ a91b8fe8-ffa0-11f1-968f-f9f8f0370da8
begin
	using Pkg
	Pkg.activate("../")
end

# ╔═╡ cbef955f-de38-49f6-b946-f5059216f3b5
using MLJ

# ╔═╡ 106d2112-2d10-47b5-be6f-d575c36633be
using Plots

# ╔═╡ fd216154-d0be-4d75-8904-11560142083a
md"# Warm up"

# ╔═╡ 1ef4a493-cb57-4790-82c8-ba333869a210
X_iris, y_iris = @load_iris

# ╔═╡ 1229244e-91f1-426f-aee1-12f57b5b01f1
schema(X_iris)

# ╔═╡ 6b13392d-3ef4-4b42-8973-0cc767573227
y_iris[1:4]

# ╔═╡ c444086a-4ed1-4960-a44e-8396b2e50a2b
levels(y_iris)

# ╔═╡ 40f73855-ea19-4583-b8ee-3b2d63b74933
DecisionTree = @load DecisionTreeClassifier pkg=DecisionTree

# ╔═╡ 1c46ec65-933c-4814-a7b5-f065b76906f4
model = DecisionTree(min_samples_split=5)

# ╔═╡ 86b804f2-ccaa-4e45-a70f-6d6afd842d72
mach = machine(model, X_iris, y_iris)

# ╔═╡ effec908-73ca-40be-8637-0e33bbcfc3b5
train_rows = vcat(1:60, 91:150)

# ╔═╡ 57e1f669-d998-4f63-a222-a121e6823bcf
fit!(mach, rows=train_rows)

# ╔═╡ 37f2fc6e-0d1c-4e04-890f-43c95458307f
fitted_params(mach)

# ╔═╡ 3403cd8c-bfa5-45b3-b338-4695172a1aff
mach.model.min_samples_split = 10

# ╔═╡ d98edaf2-d61b-461d-8bb7-f1d539c6ecb7
fit!(mach, rows=train_rows)

# ╔═╡ fd484973-15f8-404e-9569-96cb65813d0b
predict(mach, rows=71:73)

# ╔═╡ 1dc169f0-5252-4bfb-a1ae-8c44309b53a4
Xnew = (
	sepal_length = [5.1, 6.3], 
	sepal_width = [3.0, 2.5], 
	petal_length = [1.4, 4.9], 
	petal_width = [0.3, 1.5]
)

# ╔═╡ 813a0518-53ec-4489-b250-1f2eedd90875
yhat = predict(mach, Xnew)

# ╔═╡ 9d64929f-ec57-4073-95bd-b12609f6c1f2
pdf.(yhat, "virginica")

# ╔═╡ ae5fdc67-fbb0-4887-a6c7-03de6752de60
yhat[2]

# ╔═╡ 776371d9-d3b9-4e57-acec-301e9825fc4a
md"# Getting the Telco data"

# ╔═╡ 657b237b-0158-41fc-bc16-8605f4519cf8
import DataFrames

# ╔═╡ cde4a384-c338-449a-9062-969a61f08828
begin
	data = OpenML.load(42178)
	df0 = DataFrames.DataFrame(data)
	first(df0, 4)
end

# ╔═╡ 9cbe0557-7acc-4d60-ac3e-d1513106b976
md"# Type coercion"

# ╔═╡ 3ef464a3-1b18-4239-8bde-26ad71907ad8
schema(df0) |> DataFrames.DataFrame

# ╔═╡ d67fe883-ba7c-497e-878b-0595a7dbe9ac
df0.TotalCharges

# ╔═╡ 63c94be7-1b29-4643-92a1-ffcbffeccc4a
fix_blanks(v) = map(v) do x
	if x == " "
		return "0.0"
	else
		return x
	end
end

# ╔═╡ b16cad7e-b7bf-4412-a2c3-092306c3584f
df0.TotalCharges = fix_blanks(df0.TotalCharges)

# ╔═╡ 5af4e4c7-86c4-4161-b41a-cb26e68fdb54
coerce!(df0, :TotalCharges => Continuous)

# ╔═╡ 49d24364-89b5-4683-9f92-a0771a69ff2b
coerce!(df0, Textual => Multiclass)

# ╔═╡ 5909655a-0b56-4414-93a0-8d1117346d04
schema(df0)

# ╔═╡ 9cd91e52-7bed-4b94-a5cc-dd2839220c0f
coerce!(df0, :Churn => OrderedFactor)

# ╔═╡ 1298932c-d64d-4577-b6d3-550206a02fe6
levels(df0.Churn)

# ╔═╡ 6467f350-03d4-48af-8dac-dac2f838c396
schema(df0) |> DataFrames.DataFrame

# ╔═╡ 44256a46-e4ca-4ec5-a46b-8d56a87db3d2
md"# Preparing"

# ╔═╡ 061ead31-5146-41f5-b072-6e0ac682e74e
import Random.Xoshiro

# ╔═╡ 6dcc76e2-b2ef-416d-a8f8-4bcac72956d1
rng = Xoshiro(123)

# ╔═╡ 6022d66c-e034-45ce-b145-faf971c97985
df, df_test, df_dumped = partition(df0, 0.07, 0.03; stratify=df0.Churn, rng=rng)

# ╔═╡ 16500c08-a4b5-4dbc-bca5-9baf40b2cc13
md"# Splitting data"

# ╔═╡ 799b0031-3fb8-46a8-945f-11001cb68026
function split_data(df::DataFrames.DataFrame)
	y, X = unpack(df, ==(:Churn), !=(:customerID))
end

# ╔═╡ c93aac1c-c093-4c38-a241-4dc2b73d5b58
y, X = split_data(df)

# ╔═╡ fae60371-73b0-4f14-a815-09de32878901
intersect([:Churn, :customerID], schema(X).names)

# ╔═╡ a514e91c-e756-4ea4-83fe-bab8ddf3d752
ytest, Xtest = split_data(df_test)

# ╔═╡ 0983d13a-0586-40cd-9044-9c7373a49458
md"# Loading a model"

# ╔═╡ 346a99f8-3691-4aa2-839a-f97b529e9d38
Booster = @load EvoTreeClassifier pkg=EvoTrees

# ╔═╡ 549d596e-5c03-478e-a1eb-bb93372959f1
booster = Booster(rng=Xoshiro(123))

# ╔═╡ 133b915a-1edf-458c-93a5-64eedfb20577
scitype(y) <: target_scitype(booster)

# ╔═╡ cdf478d8-870e-4645-8ac4-61c184586099
models(matching(X, y))

# ╔═╡ 94da5c58-3d87-4a21-9ad8-8f88ab8677b2
md"# Building"

# ╔═╡ 9cc7470c-37c8-4635-9acc-0e262c696f24
pipe = ContinuousEncoder() |> booster

# ╔═╡ f134e9b9-25ac-48d9-b47a-6a32b2608c5f
pipe.evo_tree_classifier.max_depth

# ╔═╡ 72dab3eb-646b-4848-9cdb-a2df3db99f3c
mach_pipe = machine(pipe, X, y)

# ╔═╡ 5cd1310c-45f0-4eb7-9195-4a461c73dc70
train, validation = partition(1:length(y), 0.7)

# ╔═╡ b2694877-7426-4e5b-895d-87f115228210
fit!(mach_pipe, rows=train)

# ╔═╡ a99555cf-3a4f-4826-ae3d-496e41a40450
fp = fitted_params(mach_pipe)

# ╔═╡ e08c7901-76d1-4f91-90be-35e9d8e03e98
keys(fp)

# ╔═╡ 92a733c0-4576-4edb-b5b9-475a0c4b7342
fp.evo_tree_classifier.fitresult

# ╔═╡ 12a075eb-b6d6-4374-8e96-9aeeef3ec9bc
fi = feature_importances(mach_pipe)

# ╔═╡ e399fd52-ab1e-4311-a225-508717136840
feature_importance_table = (feature=Symbol.(first.(fi)), importance=last.(fi)) |> DataFrames.DataFrame

# ╔═╡ d33017c5-7eea-42d9-b5c4-0dc7d2997045
y_hat = predict(mach_pipe, rows=validation)

# ╔═╡ e2139e34-04be-41fa-8b36-8a80d07fa9b7
print(
    "Measurements:\n",
    "  brier loss: ", brier_loss(y_hat, y[validation]), "\n",
    "  auc:        ", auc(y_hat, y[validation]),                "\n",
    "  accuracy:   ", accuracy(mode.(y_hat), y[validation])
)

# ╔═╡ 89164da8-359e-47ae-a8d1-e4a4dd623a1c
confmat(mode.(y_hat), y[validation])

# ╔═╡ e24ac7ba-8fb2-41b1-9593-2c053af3b11e
Plots.scalefontsizes(0.85)

# ╔═╡ c8cdf51c-022a-40f3-bfe9-9c430d36b97a
roc = roc_curve(y_hat, y[validation])

# ╔═╡ 61abff33-aefb-493c-a3e8-62e3b2493457
plt = scatter(roc, legend=false)

# ╔═╡ 9eaa34c1-b664-4d2a-970a-4d470cef45d9
begin
	plot!(plt, xlab="false positive rate", ylab="true positive rate")
	plot!([0, 1], [0, 1], linewidth=2, linestyle=:dash, color=:black)
end

# ╔═╡ 9b11b6ea-60a6-483e-baa3-dd9a01c27c83
e_pipe = evaluate(
	pipe, X, y, 
	resampling=StratifiedCV(nfolds=6, rng=rng), 
	measures=[brier_loss, auc, accuracy], 
	repeats=3, 
	acceleration=CPUThreads()
)

# ╔═╡ d40b7539-ac2d-4eb6-91db-bddc84211547
unimportant_features = filter(:importance => <(0.005), feature_importance_table).feature

# ╔═╡ c462aa12-fc0e-41ac-9c3b-62c63d517558
pipe2 = ContinuousEncoder() |> FeatureSelector(
	features=unimportant_features, ignore=true
) |> booster

# ╔═╡ ff572526-2b76-4315-ac51-a6657dfddff9
controls = [
	Step(1), 
	NumberSinceBest(4), 
	TimeLimit(2/3600), 
	InvalidValue()
]

# ╔═╡ 1cce071e-05ef-4e63-a07d-f23c7b646441
iterated_pipe = IteratedModel(
	model=pipe2, 
	controls=controls, 
	measure=brier_loss, 
	resampling=Holdout(fraction_train=0.7)
)

# ╔═╡ 9c3122b3-bd76-4fbc-811b-234e80a65c00
begin
	mach_iterated_pipe = machine(iterated_pipe, X, y)
	fit!(mach_iterated_pipe)
end

# ╔═╡ 6f9c60ad-bafd-45d1-9f8f-51d09d0db6c5
md"# Hyper-parameter optimization (model tuning)"

# ╔═╡ 44d95251-63da-43f9-a3a7-f20afca2e1ab
show(iterated_pipe, 2)

# ╔═╡ e3f93463-c914-40a5-9beb-624d73e843ab
begin
	p1 = :(model.evo_tree_classifier.eta)
	p2 = :(model.evo_tree_classifier.max_depth)
	
	r1 = range(iterated_pipe, p1, lower=-2, upper=-0.5, scale=x->10^x)
	r2 = range(iterated_pipe, p2, lower=2, upper=6)
end

# ╔═╡ 722c1eb7-bbde-49c0-816b-f751622913c2
tuning = RandomSearch(rng=rng)

# ╔═╡ bd61953e-44b1-4f70-ad06-1fffc427039e
tuned_iterated_pipe = TunedModel(
	model=iterated_pipe, 
	range=[r1, r2], 
	tuning=tuning, 
	measures=[brier_loss, auc, accuracy], 
	resampling=StratifiedCV(nfolds=6, rng=rng), 
	acceleration=CPUThreads(),
	n=40
)

# ╔═╡ 901e130c-22e5-497c-a8b5-dbe1642e5d9d
mach_tuned_iterated_pipe = machine(tuned_iterated_pipe, X, y)

# ╔═╡ f33ac265-1b36-4861-b77b-9a6254dd1993
fit!(mach_tuned_iterated_pipe)

# ╔═╡ b5561b41-77ba-454f-8836-71dc4c3183a1
rpt2 = report(mach_tuned_iterated_pipe)

# ╔═╡ 7f5c507b-68cb-4529-a26e-675591b9f733
best_booster = rpt2.best_model.model.evo_tree_classifier

# ╔═╡ e8e9db0e-6850-4c15-8d3c-04876b12389b
print(
	"Optimal hyper-parameters: \n", 
	"  max_depth: ", best_booster.max_depth, "\n",
	"  eta:    ", best_booster.eta
)

# ╔═╡ 2c40e57f-85f2-4a89-85d3-275497c3b98b
e_best = rpt2.best_history_entry

# ╔═╡ c6ae3352-ad5c-426f-a210-66fbc699d1d5
e_best.evaluation

# ╔═╡ 863ae571-774b-43e2-8858-e7c1f9245d3a
rpt2.best_report.controls |> collect

# ╔═╡ 7c28144c-45d7-4b30-abfb-7a0b6417ccfb
plot(mach_tuned_iterated_pipe, size=(600, 450))

# ╔═╡ 3949e563-c431-4c30-9745-de6af3f5c74d
md"# Saving our model"

# ╔═╡ de7e74bf-ee9a-413e-85b8-09cc812c2ee9
begin
	FILE = joinpath(tempdir(), "tuned_iterated_pipe.jls")
	MLJ.save(FILE, mach_tuned_iterated_pipe)
end

# ╔═╡ a108e7a0-5b72-4251-a2d0-a7a9d7abb4da
md"# Final performance estimate"

# ╔═╡ e8bc7bc9-c9b9-4554-bd6b-ccae97be5335
e_tuned_iterated_pipe = evaluate(
	tuned_iterated_pipe, X, y, 
	resampling=StratifiedCV(nfolds=6, rng=rng), 
	measures=[brier_loss, auc, accuracy]
)

# ╔═╡ 63078f8f-2141-4f99-a706-35ef9007eed4
e_pipe

# ╔═╡ 88247fde-fe60-4959-b27c-c3f2a88e80ab
md"# Testing the final model"

# ╔═╡ f74c17e9-9632-460c-959e-7235e4390a3f
mach_restored = machine(FILE)

# ╔═╡ 8079bbdd-f163-4da1-a922-c995b66d6fcf
y_hat_tuned = predict(mach_restored, Xtest)

# ╔═╡ 167758ad-e442-4406-bcd0-bd808c44c01c
y_hat_tuned[1]

# ╔═╡ adc985f4-0a2c-43bb-9bf1-8f7b0af20f13
print(
	"Tuned model measurements on test:\n",
	" brier loss: ", brier_loss(y_hat_tuned, ytest), "\n",
	" auc:        ", auc(y_hat_tuned, ytest), "\n",
	" accuracy:   ", accuracy(mode.(y_hat_tuned), ytest)
)

# ╔═╡ c5420628-8602-4626-ae8e-468cea221c14
begin
	mach_basic = machine(pipe, X, y)
	fit!(mach_basic, verbosity=0)
	y_hat_basic = predict(mach_basic, Xtest)

	print(
		"Basic model measurements on test:\n",
		" brier loss: ", brier_loss(y_hat_basic, ytest), "\n",
		" auc:        ", auc(y_hat_basic, ytest), "\n",
		" accuracy:   ", accuracy(mode.(y_hat_basic), ytest)
	)
end

# ╔═╡ Cell order:
# ╠═a91b8fe8-ffa0-11f1-968f-f9f8f0370da8
# ╠═cbef955f-de38-49f6-b946-f5059216f3b5
# ╟─fd216154-d0be-4d75-8904-11560142083a
# ╠═1ef4a493-cb57-4790-82c8-ba333869a210
# ╠═1229244e-91f1-426f-aee1-12f57b5b01f1
# ╠═6b13392d-3ef4-4b42-8973-0cc767573227
# ╠═c444086a-4ed1-4960-a44e-8396b2e50a2b
# ╠═40f73855-ea19-4583-b8ee-3b2d63b74933
# ╠═1c46ec65-933c-4814-a7b5-f065b76906f4
# ╠═86b804f2-ccaa-4e45-a70f-6d6afd842d72
# ╠═effec908-73ca-40be-8637-0e33bbcfc3b5
# ╠═57e1f669-d998-4f63-a222-a121e6823bcf
# ╠═37f2fc6e-0d1c-4e04-890f-43c95458307f
# ╠═3403cd8c-bfa5-45b3-b338-4695172a1aff
# ╠═d98edaf2-d61b-461d-8bb7-f1d539c6ecb7
# ╠═fd484973-15f8-404e-9569-96cb65813d0b
# ╠═1dc169f0-5252-4bfb-a1ae-8c44309b53a4
# ╠═813a0518-53ec-4489-b250-1f2eedd90875
# ╠═9d64929f-ec57-4073-95bd-b12609f6c1f2
# ╠═ae5fdc67-fbb0-4887-a6c7-03de6752de60
# ╟─776371d9-d3b9-4e57-acec-301e9825fc4a
# ╠═657b237b-0158-41fc-bc16-8605f4519cf8
# ╠═cde4a384-c338-449a-9062-969a61f08828
# ╟─9cbe0557-7acc-4d60-ac3e-d1513106b976
# ╠═3ef464a3-1b18-4239-8bde-26ad71907ad8
# ╠═d67fe883-ba7c-497e-878b-0595a7dbe9ac
# ╠═63c94be7-1b29-4643-92a1-ffcbffeccc4a
# ╠═b16cad7e-b7bf-4412-a2c3-092306c3584f
# ╠═5af4e4c7-86c4-4161-b41a-cb26e68fdb54
# ╠═49d24364-89b5-4683-9f92-a0771a69ff2b
# ╠═5909655a-0b56-4414-93a0-8d1117346d04
# ╠═9cd91e52-7bed-4b94-a5cc-dd2839220c0f
# ╠═1298932c-d64d-4577-b6d3-550206a02fe6
# ╠═6467f350-03d4-48af-8dac-dac2f838c396
# ╟─44256a46-e4ca-4ec5-a46b-8d56a87db3d2
# ╠═061ead31-5146-41f5-b072-6e0ac682e74e
# ╠═6dcc76e2-b2ef-416d-a8f8-4bcac72956d1
# ╠═6022d66c-e034-45ce-b145-faf971c97985
# ╟─16500c08-a4b5-4dbc-bca5-9baf40b2cc13
# ╠═799b0031-3fb8-46a8-945f-11001cb68026
# ╠═c93aac1c-c093-4c38-a241-4dc2b73d5b58
# ╠═fae60371-73b0-4f14-a815-09de32878901
# ╠═a514e91c-e756-4ea4-83fe-bab8ddf3d752
# ╟─0983d13a-0586-40cd-9044-9c7373a49458
# ╠═346a99f8-3691-4aa2-839a-f97b529e9d38
# ╠═549d596e-5c03-478e-a1eb-bb93372959f1
# ╠═133b915a-1edf-458c-93a5-64eedfb20577
# ╠═cdf478d8-870e-4645-8ac4-61c184586099
# ╟─94da5c58-3d87-4a21-9ad8-8f88ab8677b2
# ╠═9cc7470c-37c8-4635-9acc-0e262c696f24
# ╠═f134e9b9-25ac-48d9-b47a-6a32b2608c5f
# ╠═72dab3eb-646b-4848-9cdb-a2df3db99f3c
# ╠═5cd1310c-45f0-4eb7-9195-4a461c73dc70
# ╠═b2694877-7426-4e5b-895d-87f115228210
# ╠═a99555cf-3a4f-4826-ae3d-496e41a40450
# ╠═e08c7901-76d1-4f91-90be-35e9d8e03e98
# ╠═92a733c0-4576-4edb-b5b9-475a0c4b7342
# ╠═12a075eb-b6d6-4374-8e96-9aeeef3ec9bc
# ╠═e399fd52-ab1e-4311-a225-508717136840
# ╠═d33017c5-7eea-42d9-b5c4-0dc7d2997045
# ╠═e2139e34-04be-41fa-8b36-8a80d07fa9b7
# ╠═89164da8-359e-47ae-a8d1-e4a4dd623a1c
# ╠═106d2112-2d10-47b5-be6f-d575c36633be
# ╠═e24ac7ba-8fb2-41b1-9593-2c053af3b11e
# ╠═c8cdf51c-022a-40f3-bfe9-9c430d36b97a
# ╠═61abff33-aefb-493c-a3e8-62e3b2493457
# ╠═9eaa34c1-b664-4d2a-970a-4d470cef45d9
# ╠═9b11b6ea-60a6-483e-baa3-dd9a01c27c83
# ╠═d40b7539-ac2d-4eb6-91db-bddc84211547
# ╠═c462aa12-fc0e-41ac-9c3b-62c63d517558
# ╠═ff572526-2b76-4315-ac51-a6657dfddff9
# ╠═1cce071e-05ef-4e63-a07d-f23c7b646441
# ╠═9c3122b3-bd76-4fbc-811b-234e80a65c00
# ╟─6f9c60ad-bafd-45d1-9f8f-51d09d0db6c5
# ╠═44d95251-63da-43f9-a3a7-f20afca2e1ab
# ╠═e3f93463-c914-40a5-9beb-624d73e843ab
# ╠═722c1eb7-bbde-49c0-816b-f751622913c2
# ╠═bd61953e-44b1-4f70-ad06-1fffc427039e
# ╠═901e130c-22e5-497c-a8b5-dbe1642e5d9d
# ╠═f33ac265-1b36-4861-b77b-9a6254dd1993
# ╠═b5561b41-77ba-454f-8836-71dc4c3183a1
# ╠═7f5c507b-68cb-4529-a26e-675591b9f733
# ╠═e8e9db0e-6850-4c15-8d3c-04876b12389b
# ╠═2c40e57f-85f2-4a89-85d3-275497c3b98b
# ╠═c6ae3352-ad5c-426f-a210-66fbc699d1d5
# ╠═863ae571-774b-43e2-8858-e7c1f9245d3a
# ╠═7c28144c-45d7-4b30-abfb-7a0b6417ccfb
# ╟─3949e563-c431-4c30-9745-de6af3f5c74d
# ╠═de7e74bf-ee9a-413e-85b8-09cc812c2ee9
# ╟─a108e7a0-5b72-4251-a2d0-a7a9d7abb4da
# ╠═e8bc7bc9-c9b9-4554-bd6b-ccae97be5335
# ╠═63078f8f-2141-4f99-a706-35ef9007eed4
# ╠═88247fde-fe60-4959-b27c-c3f2a88e80ab
# ╠═f74c17e9-9632-460c-959e-7235e4390a3f
# ╠═8079bbdd-f163-4da1-a922-c995b66d6fcf
# ╠═167758ad-e442-4406-bcd0-bd808c44c01c
# ╠═adc985f4-0a2c-43bb-9bf1-8f7b0af20f13
# ╠═c5420628-8602-4626-ae8e-468cea221c14
