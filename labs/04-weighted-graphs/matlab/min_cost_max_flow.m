function [flow_value, total_cost, flow] = min_cost_max_flow(capacity, cost, source, sink, limit)
% MIN_COST_MAX_FLOW Successive shortest augmenting paths with Bellman-Ford.
validateattributes(capacity, {'numeric'}, {'2d', 'square', 'nonnegative'});
validateattributes(cost, {'numeric'}, {'size', size(capacity)});
n = size(capacity, 1);
if nargin < 5, limit = inf; end
flow = zeros(n); flow_value = 0; total_cost = 0;
while flow_value < limit
    residual = capacity - flow;
    residual = max(residual, 0);
    residual = residual + (flow' > 0) .* flow';
    residual(1:n+1:end) = 0;
    residual_cost = cost;
    for u = 1:n
        for v = 1:n
            if flow(v, u) > 0
                residual_cost(u, v) = -cost(v, u);
            end
        end
    end
    distance = inf(1, n); predecessor = zeros(1, n); distance(source) = 0;
    for pass = 1:n-1
        changed = false;
        for u = 1:n
            if isinf(distance(u)), continue; end
            for v = 1:n
                if residual(u, v) > 0 && distance(u) + residual_cost(u, v) < distance(v)
                    distance(v) = distance(u) + residual_cost(u, v);
                    predecessor(v) = u; changed = true;
                end
            end
        end
        if ~changed, break; end
    end
    if isinf(distance(sink)), break; end
    delta = limit - flow_value; v = sink;
    while v ~= source
        u = predecessor(v); delta = min(delta, residual(u, v)); v = u;
    end
    v = sink;
    while v ~= source
        u = predecessor(v);
        if capacity(u, v) > 0
            flow(u, v) = flow(u, v) + delta;
            total_cost = total_cost + delta * cost(u, v);
        else
            flow(v, u) = flow(v, u) - delta;
            total_cost = total_cost - delta * cost(v, u);
        end
        v = u;
    end
    flow_value = flow_value + delta;
end
end
