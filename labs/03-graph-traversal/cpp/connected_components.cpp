#include <iostream>
#include <vector>

// Input: number of vertices n, number of undirected edges m, then m pairs.
// Vertices in the input are numbered from 1 to n.
int main() {
    std::ios::sync_with_stdio(false);
    std::cin.tie(nullptr);

    int n = 0, m = 0;
    if (!(std::cin >> n >> m) || n < 0 || m < 0) return 1;
    std::vector<std::vector<int>> graph(n);
    for (int i = 0; i < m; ++i) {
        int a = 0, b = 0;
        std::cin >> a >> b;
        if (a < 1 || a > n || b < 1 || b > n) return 1;
        graph[a - 1].push_back(b - 1);
        graph[b - 1].push_back(a - 1);
    }

    std::vector<bool> visited(n, false);
    std::vector<std::vector<int>> components;
    for (int start = 0; start < n; ++start) {
        if (visited[start]) continue;
        std::vector<int> stack{start};
        visited[start] = true;
        components.emplace_back();
        while (!stack.empty()) {
            int u = stack.back();
            stack.pop_back();
            components.back().push_back(u + 1);
            for (int v : graph[u]) {
                if (!visited[v]) {
                    visited[v] = true;
                    stack.push_back(v);
                }
            }
        }
    }

    std::cout << components.size() << '\n';
    for (const auto& component : components) {
        for (std::size_t i = 0; i < component.size(); ++i) {
            if (i) std::cout << ' ';
            std::cout << component[i];
        }
        std::cout << '\n';
    }
}

