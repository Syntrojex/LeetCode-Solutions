class Solution {
public:
    bool isMatch(string s, string p) {
        int m = s.length();
        int n = p.length();
        
        // dp[i][j] batata hai ke s ke pehle i chars, p ke pehle j chars se match karte hain ya nahi
        vector<vector<bool>> dp(m + 1, vector<bool>(n + 1, false));
        dp[0][0] = true; // Khali string aur khali pattern match karte hain

        // Khali string ke saath '*' wale patterns (jaise "a*", "a*b*") ko handle karein
        for (int j = 2; j <= n; j++) {
            if (p[j - 1] == '*') {
                dp[0][j] = dp[0][j - 2];
            }
        }

        for (int i = 1; i <= m; i++) {
            for (int j = 1; j <= n; j++) {
                // Case 1: Direct character match ya '.' wildcard
                if (p[j - 1] == '.' || p[j - 1] == s[i - 1]) {
                    dp[i][j] = dp[i - 1][j - 1];
                } 
                // Case 2: '*' wildcard (zero ya zyada baar pichla character)
                else if (p[j - 1] == '*') {
                    // Zero occurrence (char + '*' ko ignore karein)
                    dp[i][j] = dp[i][j - 2];
                    
                    // Ek ya zyada occurrence (agar pichla character match kare)
                    if (p[j - 2] == '.' || p[j - 2] == s[i - 1]) {
                        dp[i][j] = dp[i][j] || dp[i - 1][j];
                    }
                }
            }
        }

        return dp[m][n];
    }
};
