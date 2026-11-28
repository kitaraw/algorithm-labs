function [queue, value] = queue_dequeue(queue)
% QUEUE_DEQUEUE Remove and return the oldest queue value.
if queue.count == 0
    error('queue:Empty', 'Cannot dequeue from an empty queue.');
end
value = queue.items{queue.head};
queue.items{queue.head} = [];
queue.head = mod(queue.head, queue.capacity) + 1;
queue.count = queue.count - 1;
end

