class Solution {
  int numDistinct(String s, String t) {
    int m = s.length;
    int n = t.length;

    // Agar target string t bari hai s se, to koi subsequence nahi ban sakta
    if (m < n) return 0;

    // dp[j] batata hai ke t ke pehle j characters kitni baar ban chuke hain
    List<int> dp = List.filled(n + 1, 0);
    dp[0] = 1; // Khali string "" banane ka 1 tareeqa hota hai

    for (int i = 0; i < m; i++) {
      // Peechay se update karein taake current iteration ki values overwrite na hon
      for (int j = n; j >= 1; j--) {
        if (s[i] == t[j - 1]) {
          dp[j] += dp[j - 1];
        }
      }
    }

    return dp[n];
  }
}
