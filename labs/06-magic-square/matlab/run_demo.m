function run_demo()
% RUN_DEMO Verify row, column and diagonal sums.
for n = [3 4 5 6]
    square = magic_square(n);
    target = sum(square, 1);
    target = target(1);
    assert(all(sum(square, 1) == target));
    assert(all(sum(square, 2) == target));
    assert(sum(diag(square)) == target);
    assert(sum(diag(flipud(square))) == target);
end
disp('Magic-square checks passed.');
end
