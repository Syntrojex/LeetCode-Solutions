class Solution {
  int numIslands(List<List<String>> grid) {
    int rows = grid.length;
    int cols = grid[0].length;
    int islands = 0;

    void dfs(int r, int c) {
      if (r < 0 || c < 0 || r >= rows || c >= cols || grid[r][c] == '0') {
        return;
      }
      grid[r][c] = '0'; // Visited mark karein
      dfs(r + 1, c);
      dfs(r - 1, c);
      dfs(r, c + 1);
      dfs(r, c - 1);
    }

    for (int r = 0; r < rows; r++) {
      for (int c = 0; c < cols; c++) {
        if (grid[r][c] == '1') {
          islands++;
          dfs(r, c);
        }
      }
    }

    return islands;
  }
}
