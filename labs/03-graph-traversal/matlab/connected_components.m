function components = connected_components(adj)
% CONNECTED_COMPONENTS Return connected components of an undirected graph.
n = numel(adj);
visited = false(1, n);
components = cell(1, 0);
for start = 1:n
    if visited(start), continue; end
    queue = start; visited(start) = true; component = zeros(1, 0);
    head = 1;
    while head <= numel(queue)
        u = queue(head); head = head + 1;
        component(end + 1) = u; %#ok<AGROW>
        for v = adj{u}
            if ~visited(v)
                visited(v) = true;
                queue(end + 1) = v; %#ok<AGROW>
            end
        end
    end
    components{end + 1} = component; %#ok<AGROW>
end
end

