% Same as main.m, but runs the SVM, FFN and k-NN classifiers in parallel.

clear
close all
clc

ds_root = getenv('DS004504_ROOT');
if isfile('data.mat')
    load('data.mat', 'all_data', 'class');
else
    [all_data, class] = preload(ds_root);
    save('data.mat', 'all_data', 'class');
end

% Task: "AD-CN" | "FTD-CN" | "AD-FTD" | "all"
task = "AD-CN";
[all_data, class] = select_task(all_data, class, task);

Sub_Band = "n";
Freq_Opt = "y";
net_types = ["svm", "ffn", "knn"];
results = cell(1, numel(net_types));
parfor i = 1:numel(net_types)
    rng default
    results{i} = main_s_c(Sub_Band, Freq_Opt, net_types(i), all_data, class);
end
