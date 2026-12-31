class Solution {
  List<List<int>> permute(List<int> nums) {
    List<List<int>> result = [];
    List<bool> used = List.filled(nums.length, false);

    void backtrack(List<int> current) {
      if (current.length == nums.length) {
        result.add(List<int>.from(current));
        return;
      }

      for (int i = 0; i < nums.length; i++) {
        if (used[i]) continue;
        used[i] = true;
        current.add(nums[i]);
        backtrack(current);
        current.removeLast();
        used[i] = false;
      }
    }

    backtrack([]);
    return result;
  }
}
