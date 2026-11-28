function [edges, total_weight] = prim_mst(weights, start)
% PRIM_MST Return [from to weight] edges of a minimum spanning tree.
validateattributes(weights, {'numeric'}, {'2d', 'square'}, mfilename, 'weights');
n = size(weights, 1);
if nargin < 2, start = 1; end
validateattributes(start, {'numeric'}, {'scalar', 'integer', '>=', 1, '<=', n});
if any(weights(:) < 0), error('prim:NegativeWeight', 'Weights must be nonnegative.'); end
weights(1:n+1:end) = inf;
used = false(1, n); used(start) = true;
edges = zeros(0, 3); total_weight = 0;
for step = 1:n-1
    candidate = [inf 0 0];
    for u = find(used)
        for v = find(~used)
            if weights(u, v) < candidate(1)
                candidate = [weights(u, v), u, v];
            end
        end
    end
    if isinf(candidate(1))
        error('prim:Disconnected', 'The graph is not connected.');
    end
    edges(step, :) = [candidate(2:3), candidate(1)]; %#ok<AGROW>
    total_weight = total_weight + candidate(1);
    used(candidate(3)) = true;
end
end

