function metrics=sub_mycostfunc(solution,data,class,net_type)
filtered=sub_filtering(solution,data);

features=sub_featureextraction33(filtered);

metrics=single_c(features,class,net_type);
