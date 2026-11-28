function run_demo()
% RUN_DEMO Verify the compact practice algorithms.
assert(fibonacci_iterative(10) == 55);
[left, right, difference] = balanced_partition_difference([8 7 6 5 4 3]); %#ok<ASGLU>
assert(difference <= max([left right]));
for n = [3 4 6 5]
    square = magic_square(n);
    target = sum(square, 1);
    target = target(1);
    assert(all(sum(square, 1) == target));
    assert(all(sum(square, 2) == target));
    assert(sum(diag(square)) == target);
end
disp('Practice-task checks passed.');
end
