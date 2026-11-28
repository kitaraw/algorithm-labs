function run_demo()
% RUN_DEMO Exercise all structures with deterministic examples.
stack = stack_create(3);
stack = stack_push(stack, 'A');
stack = stack_push(stack, 'B');
[stack, value] = stack_pop(stack); assert(value == 'B'); %#ok<ASGLU>

queue = queue_create(2);
queue = queue_enqueue(queue, 10);
queue = queue_enqueue(queue, 20);
[queue, value] = queue_dequeue(queue); assert(value == 10); %#ok<ASGLU>
queue = queue_enqueue(queue, 30);

list = list_create();
for value = [4 1 7], list = list_append(list, value); end
assert(list_find(list, 1) ~= 0);
[list, removed] = list_remove(list, 1); assert(removed);

assert(josephus_survivor(7, 3) == 4);
tree = bst_create();
for value = [8 3 10 1 6 14 4 7 13]
    [tree, ~] = bst_insert(tree, value);
end
assert(bst_search(tree, 7) ~= 0);
assert(isequal(bst_inorder(tree), sort([8 3 10 1 6 14 4 7 13])));
disp('Data-structure checks passed.');
end

