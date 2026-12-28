class Solution {
  List<int> findSubstring(String s, List<String> words) {
    List<int> result = [];
    if (s.isEmpty || words.isEmpty) return result;

    int wordLen = words[0].length;
    int totalWords = words.length;
    int totalLen = wordLen * totalWords;

    if (s.length < totalLen) return result;

    Map<String, int> wordCount = {};
    for (String word in words) {
      wordCount[word] = (wordCount[word] ?? 0) + 1;
    }

    for (int i = 0; i <= s.length - totalLen; i++) {
      Map<String, int> seen = {};
      int j = 0;

      while (j < totalWords) {
        int start = i + j * wordLen;
        String currentWord = s.substring(start, start + wordLen);

        if (!wordCount.containsKey(currentWord)) {
          break;
        }

        seen[currentWord] = (seen[currentWord] ?? 0) + 1;

        if (seen[currentWord]! > wordCount[currentWord]!) {
          break;
        }

        j++;
      }

      if (j == totalWords) {
        result.add(i);
      }
    }

    return result;
  }
}
