void merge(List<int> nums1, int m, List<int> nums2, int n) {
  int k = 0;
  for (int i = m; i < nums1.length; i++) {
    nums1[i] = nums2[k++];
  }

  nums1.sort();
}

void main() {
  List<int> nums1 = [1, 2, 3, 0, 0, 0];
  List<int> nums2 = [2, 5, 6];

  merge(nums1, 3, nums2, 3);
  print(nums1); // Output: [1, 2, 2, 3, 5, 6]
}
