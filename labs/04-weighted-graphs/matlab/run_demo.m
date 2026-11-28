function run_demo()
% RUN_DEMO Verify shortest paths, MST and flow examples.
edges = [1 2 2; 1 4 4; 2 3 1; 2 4 3; 3 4 2];
[distance, ~, paths, negative_cycle] = bellman_ford(edges, 4, 1);
assert(~negative_cycle && distance(3) == 3 && isequal(paths{3}, [1 2 3]));
weights = inf(4); weights(1:5:end) = 0;
for row = 1:size(edges, 1)
    u = edges(row, 1); v = edges(row, 2); w = edges(row, 3);
    weights(u, v) = w; weights(v, u) = w;
end
[prim_edges, prim_weight] = prim_mst(weights); %#ok<ASGLU>
[kruskal_edges, kruskal_weight] = kruskal_mst(edges, 4); %#ok<ASGLU>
assert(prim_weight == kruskal_weight);
capacity = [0 3 2 0; 0 0 1 2; 0 0 0 3; 0 0 0 0];
[max_flow, ~] = edmonds_karp(capacity, 1, 4); assert(max_flow == 5);
[value, total_cost, ~] = min_cost_max_flow(capacity, [0 1 4 0; 0 0 1 2; 0 0 0 1; 0 0 0 0], 1, 4); %#ok<ASGLU>
assert(value == 5);
disp('Weighted-graph checks passed.');
end

