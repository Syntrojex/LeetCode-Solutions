class Solution {
  int uniquePathsWithObstacles(List<List<int>> obstacleGrid) {
    int m = obstacleGrid.length;
    int n = obstacleGrid[0].length;

    // Agar start ya end par hi obstacle ho to koi rasta nahi
    if (obstacleGrid[0][0] == 1 || obstacleGrid[m - 1][n - 1] == 1) {
      return 0;
    }

    List<int> dp = List.filled(n, 0);
    dp[0] = 1; // Starting point

    for (int i = 0; i < m; i++) {
      for (int j = 0; j < n; j++) {
        if (obstacleGrid[i][j] == 1) {
          // Obstacle milne par is cell ke paths 0 kar dein
          dp[j] = 0;
        } else if (j > 0) {
          // Upar (dp[j]) aur left (dp[j - 1]) ke paths jama karein
          dp[j] = dp[j] + dp[j - 1];
        }
      }
    }

    return dp[n - 1];
  }
}
