function stack = stack_create(capacity)
% STACK_CREATE Create a fixed-capacity LIFO stack.
validateattributes(capacity, {'numeric'}, {'scalar', 'integer', 'positive'});
stack.capacity = capacity;
stack.items = cell(1, capacity);
stack.top = 0;
end

