import 'dart:math';

class Solution {
  List<List<int>> criticalConnections(int n, List<List<int>> connections) {
    // 1. Adjacency list (Graph) banayein
    List<List<int>> graph = List.generate(n, (_) => []);
    for (var edge in connections) {
      int u = edge[0];
      int v = edge[1];
      graph[u].add(v);
      graph[v].add(u);
    }

    List<int> disc = List.filled(n, -1); // Node kab pehli baar visit hua
    List<int> low = List.filled(n, -1);  // Sabse chota discovery time jahan tak node pahunch sakta hai
    List<List<int>> bridges = [];
    int timer = 0;

    void dfs(int u, int parent) {
      disc[u] = timer;
      low[u] = timer;
      timer++;

      for (int v in graph[u]) {
        // Jis parent se aaye hain usay ignore karein
        if (v == parent) continue;

        if (disc[v] == -1) {
          // Agar neighbor abhi tak visit nahi hua to DFS chalayein
          dfs(v, u);

          // Wapsi par apna 'low' time update karein
          low[u] = min(low[u], low[v]);

          // Bridge Condition: Agar 'v' bina 'u' ke upar kisi node tak nahi pahunch sakta
          if (low[v] > disc[u]) {
            bridges.add([u, v]);
          }
        } else {
          // Back-edge milne par (cycle mojood hai) 'low' time update karein
          low[u] = min(low[u], disc[v]);
        }
      }
    }

    // Node 0 se DFS shuru karein (parent -1 rakh kar)
    dfs(0, -1);

    return bridges;
  }
}
