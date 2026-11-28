function [predecessor, order, paths] = dfs_paths(adj, source)
% DFS_PATHS Traverse a graph in depth-first order using an explicit stack.
n = numel(adj);
validateattributes(source, {'numeric'}, {'scalar', 'integer', '>=', 1, '<=', n});
predecessor = zeros(1, n);
visited = false(1, n);
stack = source;
order = zeros(1, 0);
while ~isempty(stack)
    u = stack(end); stack(end) = [];
    if visited(u), continue; end
    visited(u) = true;
    order(end + 1) = u; %#ok<AGROW>
    neighbours = adj{u};
    for i = numel(neighbours):-1:1
        v = neighbours(i);
        if ~visited(v)
            if predecessor(v) == 0, predecessor(v) = u; end
            stack(end + 1) = v; %#ok<AGROW>
        end
    end
end
paths = cell(1, n);
for target = 1:n
    if visited(target)
        path = target;
        while path(1) ~= source
            path = [predecessor(path(1)), path]; %#ok<AGROW>
        end
        paths{target} = path;
    end
end
end

