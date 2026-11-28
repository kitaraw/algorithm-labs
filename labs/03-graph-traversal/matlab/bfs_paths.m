function [predecessor, distance, paths] = bfs_paths(adj, source)
% BFS_PATHS Build predecessor tree and paths in an unweighted graph.
n = numel(adj);
validateattributes(source, {'numeric'}, {'scalar', 'integer', '>=', 1, '<=', n});
predecessor = zeros(1, n);
distance = inf(1, n);
distance(source) = 0;
queue = zeros(1, n); head = 1; tail = 1; queue(tail) = source;
while head <= tail
    u = queue(head); head = head + 1;
    for v = adj{u}
        if isinf(distance(v))
            predecessor(v) = u;
            distance(v) = distance(u) + 1;
            tail = tail + 1; queue(tail) = v;
        end
    end
end
paths = predecessor_paths(predecessor, source, distance);
end

function paths = predecessor_paths(predecessor, source, distance)
paths = cell(1, numel(predecessor));
for target = 1:numel(predecessor)
    if ~isinf(distance(target))
        path = target;
        while path(1) ~= source
            path = [predecessor(path(1)), path]; %#ok<AGROW>
        end
        paths{target} = path;
    end
end
end

