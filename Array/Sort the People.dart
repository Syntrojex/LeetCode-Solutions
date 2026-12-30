class Solution {
  List<String> sortPeople(List<String> names, List<int> heights) {
    Map<int, String> heightToName = {};

    for (int i = 0; i < names.length; i++) {
      heightToName[heights[i]] = names[i];
    }

    heights.sort((a, b) => b.compareTo(a)); // Descending sort

    return heights.map((h) => heightToName[h]!).toList();
  }
}
