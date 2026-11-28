function list = list_append(list, value)
% LIST_APPEND Add VALUE at the end of an indexed linked list.
node = numel(list.value) + 1;
list.value(node) = value;
list.next(node) = 0;
if list.head == 0
    list.head = node;
else
    list.next(list.tail) = node;
end
list.tail = node;
end

