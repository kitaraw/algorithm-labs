function [max_flow, flow] = edmonds_karp(capacity, source, sink)
% EDMONDS_KARP Compute maximum flow for a directed capacity matrix.
validateattributes(capacity, {'numeric'}, {'2d', 'square', 'nonnegative'}, mfilename, 'capacity');
n = size(capacity, 1);
validateattributes(source, {'numeric'}, {'scalar', 'integer', '>=', 1, '<=', n});
validateattributes(sink, {'numeric'}, {'scalar', 'integer', '>=', 1, '<=', n});
if source == sink, error('flow:SameTerminal', 'Source and sink must differ.'); end
residual = capacity; flow = zeros(n); max_flow = 0;
while true
    parent = zeros(1, n); parent(source) = -1;
    queue = source; head = 1;
    while head <= numel(queue) && parent(sink) == 0
        u = queue(head); head = head + 1;
        for v = 1:n
            if parent(v) == 0 && residual(u, v) > 0
                parent(v) = u; queue(end + 1) = v; %#ok<AGROW>
            end
        end
    end
    if parent(sink) == 0, break; end
    delta = inf; v = sink;
    while v ~= source
        u = parent(v); delta = min(delta, residual(u, v)); v = u;
    end
    v = sink;
    while v ~= source
        u = parent(v); residual(u, v) = residual(u, v) - delta;
        residual(v, u) = residual(v, u) + delta;
        flow(u, v) = flow(u, v) + delta;
        flow(v, u) = flow(v, u) - delta;
        v = u;
    end
    max_flow = max_flow + delta;
end
end

