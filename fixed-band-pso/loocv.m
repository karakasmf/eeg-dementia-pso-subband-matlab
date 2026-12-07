function metrics = loocv(features, class, net_type)
%LOOCV Leave-one-subject-out alternative to single_c (not used by main.m).

[~, col] = find(isnan(features));
features(:, unique(col)) = [];
[~, col] = find(isinf(features));
features(:, unique(col)) = [];
features = normalize(features);

lambda = 0.005;
[B, FitInfo] = lasso(features, class, 'Lambda', lambda, 'CV', 10);
coef = B(:, FitInfo.IndexMinMSE);
features = features(:, coef ~= 0);

n = size(features, 1);
testclass = zeros(n, 1);
lbl = zeros(n, 1);
sc = [];
for kkk = 1:n
    trainfeatures = features;
    trainclass = class;
    trainfeatures(kkk, :) = [];
    trainclass(kkk, :) = [];
    testclass(kkk, 1) = class(kkk);
    switch net_type
        case "svm"
            Mdl = fitcecoc(trainfeatures, trainclass);
        case "ffn"
            Mdl = fitcnet(trainfeatures, trainclass);
        case "knn"
            Mdl = fitcknn(trainfeatures, trainclass);
    end
    [lbl(kkk, 1), s] = predict(Mdl, features(kkk, :));
    sc(kkk, :) = s; %#ok<AGROW>
end

cp = classperf(testclass, lbl);
rocObj = rocmetrics(testclass, sc, Mdl.ClassNames);
metrics.AUC = max(rocObj.AUC);
metrics.ACC = cp.CorrectRate;
metrics.SENS = cp.Sensitivity;
metrics.SPEC = cp.Specificity;
metrics.PPV = cp.PositivePredictiveValue;
metrics.NPV = cp.NegativePredictiveValue;
end
