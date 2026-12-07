% Fixed-band / PSO-optimised band EEG classification on OpenNeuro ds004504.
%
% Set DS004504_ROOT (environment variable) or edit ds_root below. The first
% run builds data.mat with preload.m; later runs reuse it.

clear
close all
clc
rng default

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

% results = main_s_c(sub_band_div, freq_opt, net_type, all_data, class)
%   Sub_Band = "n": one band      Sub_Band = "y": five sub-bands (delta..gamma)
%   Freq_Opt = "n": fixed band(s) Freq_Opt = "y": band edges optimised with PSO
%   net_type = "svm" | "ffn" | "knn"
Sub_Band = "n";
Freq_Opt = "y";
net_type = "svm";
results = main_s_c(Sub_Band, Freq_Opt, net_type, all_data, class);
