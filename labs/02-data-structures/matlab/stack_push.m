function stack = stack_push(stack, value)
% STACK_PUSH Add VALUE to the top of a stack.
if stack.top >= stack.capacity
    error('stack:Full', 'Stack capacity is exhausted.');
end
stack.top = stack.top + 1;
stack.items{stack.top} = value;
end

