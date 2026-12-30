class Solution {
  List<int> topKFrequent(List<int> nums, int k) {
    Map<int, int> freq = {};
    for (int num in nums) {
      freq[num] = (freq[num] ?? 0) + 1;
    }

    // Frequency ke mutabiq buckets banayein
    List<List<int>> buckets = List.generate(nums.length + 1, (_) => []);
    freq.forEach((num, count) {
      buckets[count].add(num);
    });

    List<int> result = [];
    for (int i = buckets.length - 1; i >= 0 && result.length < k; i--) {
      for (int num in buckets[i]) {
        result.add(num);
        if (result.length == k) break;
      }
    }

    return result;
  }
}
