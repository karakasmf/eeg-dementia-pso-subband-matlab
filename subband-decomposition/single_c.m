function metrics=single_c(features,class,net_type)

[~, col] = find(isnan(features));
id=unique(col);
features(:,id)=[];
[~, col] = find(isinf(features));
id=unique(col);
features(:,id)=[];

features=normalize(features);

% lambda = 0.005;
% [B, FitInfo] = lasso(features, class, 'Lambda', lambda,'CV',10);
% idxMinMSE = FitInfo.IndexMinMSE;
% coef = B(:, idxMinMSE);
% selectedFeatures = coef ~= 0;
% features= features(:,selectedFeatures);
switch net_type
    case "svm"
        [Mdl] = fitcecoc(features,class);
        cvMdl = crossval(Mdl, 'KFold', 10);
        [lbl,sc]=kfoldPredict(cvMdl);
        cp = classperf(class,lbl);
        rocObj=rocmetrics(class,sc,Mdl.ClassNames);
        metrics.AUC=max(rocObj.AUC);
        metrics.ACC=cp.CorrectRate;
        metrics.SENS=cp.Sensitivity;
        metrics.SPEC=cp.Specificity;
        metrics.PPV=cp.PositivePredictiveValue;
        metrics.NPV=cp.NegativePredictiveValue;
    case "ffn"
        [Mdl] = fitcnet(features,class);
        cvMdl = crossval(Mdl, 'KFold', 10);
        [lbl,sc]=kfoldPredict(cvMdl);
        cp = classperf(class,lbl);
        rocObj=rocmetrics(class,sc,Mdl.ClassNames);
        metrics.AUC=max(rocObj.AUC);
        metrics.ACC=cp.CorrectRate;
        metrics.SENS=cp.Sensitivity;
        metrics.SPEC=cp.Specificity;
        metrics.PPV=cp.PositivePredictiveValue;
        metrics.NPV=cp.NegativePredictiveValue;
    case "knn"
        [Mdl] = fitcknn(features,class);
        cvMdl = crossval(Mdl, 'KFold', 10);
        [lbl,sc]=kfoldPredict(cvMdl);
        cp = classperf(class,lbl);
        rocObj=rocmetrics(class,sc,Mdl.ClassNames);
        metrics.AUC=max(rocObj.AUC);
        metrics.ACC=cp.CorrectRate;
        metrics.SENS=cp.Sensitivity;
        metrics.SPEC=cp.Specificity;
        metrics.PPV=cp.PositivePredictiveValue;
        metrics.NPV=cp.NegativePredictiveValue;
end