function [selected, total_weight] = kruskal_mst(edges, vertex_count)
% KRUSKAL_MST Return a minimum spanning tree from [from to weight] edges.
validateattributes(edges, {'numeric'}, {'2d', 'ncols', 3}, mfilename, 'edges');
validateattributes(vertex_count, {'numeric'}, {'scalar', 'integer', 'positive'});
if any(edges(:, 1) < 1 | edges(:, 1) > vertex_count | ...
        edges(:, 2) < 1 | edges(:, 2) > vertex_count)
    error('kruskal:InvalidVertex', 'Edge endpoints must be in the graph.');
end
[~, order] = sort(edges(:, 3));
edges = edges(order, :);
parent = 1:vertex_count;
rank = zeros(1, vertex_count);
selected = zeros(0, 3); total_weight = 0;
for i = 1:size(edges, 1)
    u = edges(i, 1); v = edges(i, 2);
    ru = find_root(u); rv = find_root(v);
    if ru == rv, continue; end
    selected(end + 1, :) = edges(i, :); %#ok<AGROW>
    total_weight = total_weight + edges(i, 3);
    union_roots(ru, rv);
    if size(selected, 1) == vertex_count - 1, break; end
end
if size(selected, 1) ~= vertex_count - 1
    error('kruskal:Disconnected', 'The graph is not connected.');
end

    function root = find_root(node)
        root = node;
        while parent(root) ~= root
            parent(root) = parent(parent(root));
            root = parent(root);
        end
    end
    function union_roots(left, right)
        if rank(left) < rank(right)
            parent(left) = right;
        elseif rank(left) > rank(right)
            parent(right) = left;
        else
            parent(right) = left;
            rank(left) = rank(left) + 1;
        end
    end
end
