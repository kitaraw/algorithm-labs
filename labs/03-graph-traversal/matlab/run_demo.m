function run_demo()
% RUN_DEMO Demonstrate BFS, DFS and connected components.
adj = sample_graph();
[pred, distance, paths] = bfs_paths(adj, 1); %#ok<ASGLU>
[~, order, ~] = dfs_paths(adj, 1);
components = connected_components(adj);
assert(isequal(paths{3}, [1 2 3]));
assert(isequal(order, [1 2 3 4 5]));
assert(numel(components) == 1);
disp('BFS distances:'); disp(distance);
disp('DFS order:'); disp(order);
end

