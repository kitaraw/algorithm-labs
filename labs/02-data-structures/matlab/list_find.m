function node = list_find(list, value)
% LIST_FIND Return the first node index containing VALUE, or zero.
node = list.head;
while node ~= 0
    if isequal(list.value(node), value)
        return;
    end
    node = list.next(node);
end
end

