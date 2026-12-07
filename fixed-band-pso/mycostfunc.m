function metrics=mycostfunc(solution,data,class,net_type)


filtered=filtering(solution,data);

features=featureextraction33(filtered);
metrics=single_c(features,class,net_type);
