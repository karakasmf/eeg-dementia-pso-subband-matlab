% PSO-optimised band + sub-band decomposition features (TQWT, VMD, EMD, CiSSA)
% for AD vs. CN classification.
%
% Input .mat file with
%   all_data : N x 1 cell, each cell a [19 x samples] EEG segment at 128 Hz
%   class    : N x 1, 0 = AD, 1 = CN
% (see README for the two datasets used).

clear
close all
clc
rng('default')

data_file = 'data1.mat';
load(data_file, 'all_data', 'class');
class = double(class);

% Features computed on the PSO-selected band:
%   "entropy" : Tsallis, Shannon, log-energy and Renyi entropy per channel
%   "jx33"    : 21 Jx-EEGT features per channel
%   "tqwt"    : entropy features of each TQWT sub-band (5 levels, Q = 2)
%   "vmd"     : entropy features of each VMD mode (6 modes)
%   "emd"     : 44 Jx-EMGT features of each IMF (up to 6 IMFs)
%   "cissa"   : 44 Jx-EMGT features of each CiSSA component (L = 11)
feature_method = "tqwt";
net_type = "svm";   % "svm" | "ffn" | "knn"

nVar = 2;           % lower and upper band edge (Hz), searched in 1-30 Hz
CostFunction = @(x, y, z, q) mycostfunc(x, y, z, q, feature_method);
results = pso(all_data, class, CostFunction, nVar, net_type);
