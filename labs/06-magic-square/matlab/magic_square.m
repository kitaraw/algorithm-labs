function square = magic_square(n)
% MAGIC_SQUARE Construct a normal magic square for any n >= 3.
validateattributes(n, {'numeric'}, {'scalar', 'integer', '>=', 3});
if mod(n, 2) == 1
    square = odd_square(n);
elseif mod(n, 4) == 0
    square = doubly_even_square(n);
else
    square = singly_even_square(n);
end
end

function square = odd_square(n)
square = zeros(n);
i = 1; j = ceil(n / 2);
for value = 1:n^2
    square(i, j) = value;
    next_i = mod(i - 2, n) + 1;
    next_j = mod(j, n) + 1;
    if square(next_i, next_j) ~= 0
        i = mod(i, n) + 1;
    else
        i = next_i; j = next_j;
    end
end
end

function square = doubly_even_square(n)
square = reshape(1:n^2, n, n).';
for i = 1:n
    for j = 1:n
        if mod(i - 1, 4) == mod(j - 1, 4) || ...
                mod(i - 1, 4) + mod(j - 1, 4) == 3
            square(i, j) = n^2 + 1 - square(i, j);
        end
    end
end
end

function square = singly_even_square(n)
half = n / 2;
base = odd_square(half);
offset = half^2;
square = [base, base + 2 * offset; base + 3 * offset, base + offset];
k = (n - 2) / 4;
columns = [1:k, n - k + 2:n];
top = 1:half; bottom = half + 1:n;
square([top bottom], columns) = square([bottom top], columns);
column = k + 1;
square([column column + half], [1 column]) = ...
    square([column + half column], [1 column]);
end

