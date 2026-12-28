class Solution {
  List<int> getRow(int rowIndex) {
    // Shuru mein saare elements 1 rakh lein
    List<int> row = List.filled(rowIndex + 1, 1);

    for (int i = 1; i <= rowIndex; i++) {
      // Peechay se update karein taake purani values overwrite na hon
      for (int j = i - 1; j >= 1; j--) {
        row[j] = row[j] + row[j - 1];
      }
    }

    return row;
  }
}
