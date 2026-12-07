function [all_data, class] = preload(root, fs_in, t_start, t_stop, decim)
%PRELOAD Load one EEG segment per subject from OpenNeuro ds004504.
%
%   [all_data, class] = preload(root) reads the preprocessed recordings in
%   <root>/derivatives/sub-XXX/eeg/*_eeg.set and the labels in
%   <root>/participants.tsv.
%
%   all_data : N x 1 cell, each cell a [channels x samples] matrix
%   class    : N x 1 double, 0 = AD (Group A), 1 = CN (Group C), 2 = FTD (Group F)
%
%   One segment is kept per subject: from t_start to t_stop seconds of the
%   recording, decimated by decim (defaults: 180-240 s, 500 Hz -> 250 Hz).
%   The derivatives are already band-pass filtered (0.5-45 Hz), so the plain
%   decimation does not alias.

if nargin < 2 || isempty(fs_in),   fs_in = 500;  end
if nargin < 3 || isempty(t_start), t_start = 180; end
if nargin < 4 || isempty(t_stop),  t_stop = 240;  end
if nargin < 5 || isempty(decim),   decim = 2;    end

opts = detectImportOptions(fullfile(root, 'participants.tsv'), ...
    'FileType', 'text', 'Delimiter', '\t');
opts = setvartype(opts, {'participant_id', 'Group'}, 'char');
participants = readtable(fullfile(root, 'participants.tsv'), opts);

group_code = containers.Map({'A', 'C', 'F'}, {0, 1, 2});
idx = fs_in * t_start : decim : fs_in * t_stop;

n = height(participants);
all_data = cell(n, 1);
class = zeros(n, 1);
for k = 1:n
    sid = participants.participant_id{k};
    files = dir(fullfile(root, 'derivatives', sid, 'eeg', '*_eeg.set'));
    if isempty(files)
        error('preload:missing', 'No .set file found for %s', sid);
    end
    S = load(fullfile(files(1).folder, files(1).name), '-mat', 'data');
    all_data{k, 1} = S.data(:, idx);
    class(k, 1) = group_code(participants.Group{k});
    fprintf('Subject loaded -> %s\n', sid);
end
end
