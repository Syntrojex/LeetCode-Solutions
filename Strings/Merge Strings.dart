class Solution {
  String mergeAlternately(String word1, String word2) {
    StringBuffer result = StringBuffer();
    int i = 0, j = 0;

    while (i < word1.length || j < word2.length) {
      if (i < word1.length) result.write(word1[i++]);
      if (j < word2.length) result.write(word2[j++]);
    }

    return result.toString();
  }
}
