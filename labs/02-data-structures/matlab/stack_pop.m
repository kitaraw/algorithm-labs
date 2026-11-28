function [stack, value] = stack_pop(stack)
% STACK_POP Remove and return the top stack value.
if stack.top == 0
    error('stack:Empty', 'Cannot pop from an empty stack.');
end
value = stack.items{stack.top};
stack.items{stack.top} = [];
stack.top = stack.top - 1;
end

