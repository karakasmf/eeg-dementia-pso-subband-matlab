function metrics = mycostfunc(solution, data, class, net_type, feature_method)
%MYCOSTFUNC Filter with the candidate band, extract features, cross-validate.

filtered = filtering(solution, data);
switch feature_method
    case "entropy"
        features = featureextraction3(filtered);
    case "jx33"
        features = featureextraction33(filtered);
    case "tqwt"
        features = featureextractiontqwt(filtered);
    case "vmd"
        features = featureextractionvmd(filtered);
    case "emd"
        features = featureextractionemd(filtered);
    case "cissa"
        features = featureextractioncissa(filtered);
    otherwise
        error('mycostfunc:method', 'Unknown feature method "%s"', feature_method);
end
metrics = single_c(features, class, net_type);
end
