# 03 — Обходы графа и компоненты связности

## Задание

Для графа, заданного списками смежности, построить деревья путей из выбранной вершины с помощью поиска в ширину и поиска в глубину. Затем разбить неориентированный граф на компоненты связности. Сравнить области применения и сложность BFS/DFS.

The lab builds predecessor trees with BFS and DFS and finds connected components in an undirected graph. Both MATLAB and a small C++17 implementation are included.

## Реализации

- `bfs_paths.m` — кратчайшие по числу рёбер пути в невзвешенном графе, O(|V|+|E|);
- `dfs_paths.m` — обход в глубину с явным стеком, O(|V|+|E|);
- `connected_components.m` — серия обходов по непосещённым вершинам, O(|V|+|E|);
- `connected_components.cpp` — тот же алгоритм для формата `n m`, затем `m` пар рёбер.

Пути недостижимых вершин возвращаются пустыми ячейками, а не фиктивной последовательностью из самой вершины. Это исправляет неоднозначность исходного отчёта.

```matlab
cd('labs/03-graph-traversal/matlab');
run_demo
```

![Граф из отчёта о компонентах связности](docs/images/connected-components-graph.png)

