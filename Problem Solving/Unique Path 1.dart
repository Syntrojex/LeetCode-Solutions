class Solution {
  int uniquePaths(int m, int n) {
    // Pehli row ke har cell par pahunchne ka sirf 1 hi tareeqa hai (seedha right)
    List<int> dp = List.filled(n, 1);

    // Baqi rows ke liye paths jama karte jayein
    for (int i = 1; i < m; i++) {
      for (int j = 1; j < n; j++) {
        dp[j] = dp[j] + dp[j - 1];
      }
    }

    return dp[n - 1];
  }
}
