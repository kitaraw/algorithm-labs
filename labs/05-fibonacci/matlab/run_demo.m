function run_demo()
% RUN_DEMO Check several Fibonacci values.
expected = [0 1 1 2 3 5 8 13 21 34 55];
actual = arrayfun(@fibonacci_iterative, 0:10);
assert(isequal(actual, expected));
disp('Fibonacci checks passed.');
end
