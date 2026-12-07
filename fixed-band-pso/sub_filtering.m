function filtered = sub_filtering(solution, data)
%SUB_FILTERING Split every subject into five FIR sub-bands.
%   solution: 1 x 10 in [0, 1]; each pair sets the edges of one band inside
%   its clinical range (delta 0.5-4, theta 4-8, alpha 8-12, beta 12-25,
%   gamma 25-45 Hz). solution = [0 1 0 1 0 1 0 1 0 1] gives the fixed bands.
%   data: N x 1 cell of [channels x samples] at 250 Hz.
%   filtered: N x 5 cell.

fs = 250;
ranges = [0.5 4; 4 8; 8 12; 12 25; 25 45];
b = zeros(5, 251);
for k = 1:5
    s = sort(solution(2 * k - 1 : 2 * k));
    x = (ranges(k, 2) - ranges(k, 1)) * s + ranges(k, 1);
    x = min_bandwidth(x, ranges(k, 1), ranges(k, 2), 0.5);
    b(k, :) = fir1(250, x / (fs / 2), 'bandpass');
end

filtered = cell(size(data, 1), 5);
for j = 1:5
    for i = 1:size(data, 1)
        filtered{i, j} = filter(b(j, :), 1, data{i, 1}, [], 2);
    end
end
end

function x = min_bandwidth(x, lo, hi, bw)
% Keep at least bw Hz between the edges (fir1 needs increasing edges).
if x(2) - x(1) < bw
    c = min(max(mean(x), lo + bw / 2), hi - bw / 2);
    x = [c - bw / 2, c + bw / 2];
end
end
