function [left, right, difference] = balanced_partition_difference(values)
% BALANCED_PARTITION_DIFFERENCE Greedily split values into two near-equal sums.
validateattributes(values, {'numeric'}, {'vector', 'real', 'finite', 'nonnegative'});
values = sort(values(:).', 'descend');
left = zeros(1, 0); right = zeros(1, 0); left_sum = 0; right_sum = 0;
for value = values
    if left_sum <= right_sum
        left(end + 1) = value; left_sum = left_sum + value; %#ok<AGROW>
    else
        right(end + 1) = value; right_sum = right_sum + value; %#ok<AGROW>
    end
end
difference = abs(left_sum - right_sum);
end
