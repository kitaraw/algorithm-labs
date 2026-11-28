function out = shell_sort(values)
% SHELL_SORT Shell sort with the halving gap sequence.
validateattributes(values, {'numeric'}, {'vector'}, mfilename, 'values');
out = values(:).';
gap = floor(numel(out) / 2);
while gap >= 1
    for i = gap + 1:numel(out)
        value = out(i);
        j = i;
        while j > gap && out(j - gap) > value
            out(j) = out(j - gap);
            j = j - gap;
        end
        out(j) = value;
    end
    gap = floor(gap / 2);
end
end

