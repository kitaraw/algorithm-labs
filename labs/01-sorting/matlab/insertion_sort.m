function out = insertion_sort(values)
% INSERTION_SORT In-place insertion sort.
validateattributes(values, {'numeric'}, {'vector'}, mfilename, 'values');
out = values(:).';
for i = 2:numel(out)
    key = out(i);
    j = i - 1;
    while j >= 1 && out(j) > key
        out(j + 1) = out(j);
        j = j - 1;
    end
    out(j + 1) = key;
end
end

