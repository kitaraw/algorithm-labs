function out = quick_sort(values)
% QUICK_SORT Quicksort using a middle-element pivot.
validateattributes(values, {'numeric'}, {'vector'}, mfilename, 'values');
out = values(:).';
if numel(out) > 1
    out = quick_sort_range(out, 1, numel(out));
end
end

function values = quick_sort_range(values, first, last)
i = first; j = last;
pivot = values(first + floor((last - first) / 2));
while i <= j
    while values(i) < pivot, i = i + 1; end
    while values(j) > pivot, j = j - 1; end
    if i <= j
        [values(i), values(j)] = deal(values(j), values(i));
        i = i + 1; j = j - 1;
    end
end
if first < j, values = quick_sort_range(values, first, j); end
if i < last, values = quick_sort_range(values, i, last); end
end

