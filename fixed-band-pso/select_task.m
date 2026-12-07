function [all_data, class] = select_task(all_data, class, task)
%SELECT_TASK Keep the subjects of one classification task.
%   Labels: 0 = AD, 1 = CN, 2 = FTD.
%   task: "AD-CN", "FTD-CN", "AD-FTD" or "all" (3-class).

switch task
    case "AD-CN"
        keep = [0 1];
    case "FTD-CN"
        keep = [1 2];
    case "AD-FTD"
        keep = [0 2];
    case "all"
        keep = [0 1 2];
    otherwise
        error('select_task:task', 'Unknown task "%s"', task);
end
mask = ismember(class, keep);
all_data = all_data(mask);
class = double(class(mask));
end
