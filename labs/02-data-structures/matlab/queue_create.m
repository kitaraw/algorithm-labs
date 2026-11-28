function queue = queue_create(capacity)
% QUEUE_CREATE Create a fixed-capacity circular FIFO queue.
validateattributes(capacity, {'numeric'}, {'scalar', 'integer', 'positive'});
queue.capacity = capacity;
queue.items = cell(1, capacity);
queue.head = 1;
queue.tail = 1;
queue.count = 0;
end

