function queue = queue_enqueue(queue, value)
% QUEUE_ENQUEUE Add VALUE to the tail of a circular queue.
if queue.count == queue.capacity
    error('queue:Full', 'Queue capacity is exhausted.');
end
queue.items{queue.tail} = value;
queue.tail = mod(queue.tail, queue.capacity) + 1;
queue.count = queue.count + 1;
end

