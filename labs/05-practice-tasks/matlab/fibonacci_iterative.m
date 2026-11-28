function value = fibonacci_iterative(n)
% FIBONACCI_ITERATIVE Return F(n) with F(0)=0 and F(1)=1.
validateattributes(n, {'numeric'}, {'scalar', 'integer', 'nonnegative'});
if n == 0, value = 0; return; end
previous = 0; current = 1;
for i = 2:n
    [previous, current] = deal(current, previous + current);
end
value = current;
end

