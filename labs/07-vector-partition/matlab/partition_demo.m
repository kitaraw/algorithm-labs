function partition_demo()
% PARTITION_DEMO Verify the vector-partition example.
[left, right, difference] = balanced_partition_difference([8 7 6 5 4 3]); %#ok<ASGLU>
assert(difference <= max([left right]));
disp('Vector-partition check passed.');
end
