function out = merge_sort(values)
% MERGE_SORT Stable merge sort for a numeric vector.
validateattributes(values, {'numeric'}, {'vector'}, mfilename, 'values');
out = values(:).';
if numel(out) < 2
    return;
end
mid = floor(numel(out) / 2);
left = merge_sort(out(1:mid));
right = merge_sort(out(mid + 1:end));
out = merge_two(left, right);
end

function out = merge_two(left, right)
out = zeros(1, numel(left) + numel(right), 'like', [left right]);
i = 1; j = 1; k = 1;
while i <= numel(left) && j <= numel(right)
    if left(i) <= right(j)
        out(k) = left(i); i = i + 1;
    else
        out(k) = right(j); j = j + 1;
    end
    k = k + 1;
end
if i <= numel(left), out(k:end) = left(i:end); end
if j <= numel(right), out(k:end) = right(j:end); end
end

