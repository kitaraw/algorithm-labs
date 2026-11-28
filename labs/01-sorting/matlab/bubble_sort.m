function out = bubble_sort(values)
% BUBBLE_SORT Stable bubble sort with an early-exit check.
validateattributes(values, {'numeric'}, {'vector'}, mfilename, 'values');
out = values(:).';
for last = numel(out):-1:2
    swapped = false;
    for i = 1:last-1
        if out(i) > out(i + 1)
            [out(i), out(i + 1)] = deal(out(i + 1), out(i));
            swapped = true;
        end
    end
    if ~swapped
        break;
    end
end
end

