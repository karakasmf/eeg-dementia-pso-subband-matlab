function filtered = filtering(solution, data)
%FILTERING Band-pass every subject with one FIR band.
%   solution: 1 x 2 in [0, 1], mapped to band edges in 0.5-45 Hz.
%   data: N x 1 cell of [channels x samples] at 250 Hz.

fs = 250;
x = sort((45 - 0.5) * solution + 0.5);
x = min_bandwidth(x, 0.5, 45, 1);
b = fir1(250, x / (fs / 2), 'bandpass');
filtered = cell(size(data, 1), 1);
for i = 1:size(data, 1)
    filtered{i, 1} = filter(b, 1, data{i, 1}, [], 2);
end
end

function x = min_bandwidth(x, lo, hi, bw)
% PSO can push both edges to the same value (e.g. both clipped at a bound);
% fir1 needs increasing edges, so keep at least bw Hz between them.
if x(2) - x(1) < bw
    c = min(max(mean(x), lo + bw / 2), hi - bw / 2);
    x = [c - bw / 2, c + bw / 2];
end
end
