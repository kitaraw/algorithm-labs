function [distance, predecessor, paths, has_negative_cycle] = bellman_ford(edges, vertex_count, source)
% BELLMAN_FORD Shortest paths from SOURCE for an edge list [u v weight].
validateattributes(edges, {'numeric'}, {'2d', 'ncols', 3}, mfilename, 'edges');
validateattributes(vertex_count, {'numeric'}, {'scalar', 'integer', 'positive'});
validateattributes(source, {'numeric'}, {'scalar', 'integer', '>=', 1, '<=', vertex_count});
if any(edges(:, 1) < 1 | edges(:, 1) > vertex_count | ...
        edges(:, 2) < 1 | edges(:, 2) > vertex_count)
    error('bellman:InvalidVertex', 'Edge endpoints must be in the graph.');
end
distance = inf(1, vertex_count);
predecessor = zeros(1, vertex_count);
distance(source) = 0;
for pass = 1:vertex_count - 1
    changed = false;
    for e = 1:size(edges, 1)
        u = edges(e, 1); v = edges(e, 2); weight = edges(e, 3);
        if distance(u) < inf && distance(u) + weight < distance(v)
            distance(v) = distance(u) + weight;
            predecessor(v) = u;
            changed = true;
        end
    end
    if ~changed, break; end
end
has_negative_cycle = false;
for e = 1:size(edges, 1)
    u = edges(e, 1); v = edges(e, 2); weight = edges(e, 3);
    if distance(u) < inf && distance(u) + weight < distance(v)
        has_negative_cycle = true;
        break;
    end
end
paths = cell(1, vertex_count);
if ~has_negative_cycle
    for target = 1:vertex_count
        if ~isinf(distance(target))
            path = target;
            while path(1) ~= source
                path = [predecessor(path(1)), path]; %#ok<AGROW>
            end
            paths{target} = path;
        end
    end
end
end
