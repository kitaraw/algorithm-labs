function [list, removed] = list_remove(list, value)
% LIST_REMOVE Remove the first node containing VALUE.
removed = false;
previous = 0;
node = list.head;
while node ~= 0
    if isequal(list.value(node), value)
        if previous == 0
            list.head = list.next(node);
        else
            list.next(previous) = list.next(node);
        end
        if list.tail == node
            list.tail = previous;
        end
        list.value(node) = [];
        list.next(node) = [];
        % Compact indexes to keep the representation easy to inspect.
        if node <= numel(list.value)
            list.next(list.next >= node & list.next ~= 0) = ...
                list.next(list.next >= node & list.next ~= 0) - 1;
        end
        if list.head >= node, list.head = list.head - 1; end
        if list.tail >= node, list.tail = list.tail - 1; end
        removed = true;
        return;
    end
    previous = node;
    node = list.next(node);
end
end

