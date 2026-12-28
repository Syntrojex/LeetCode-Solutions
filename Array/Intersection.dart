class Solution {
  // Alag function jo sorted list mein se duplicates hatata hai
  List<int> removeDuplicates(List<int> arr) {
    if (arr.isEmpty) return [];

    List<int> cleanResult = [];
    cleanResult.add(arr[0]); // Pehla element hamesha unique hoga

    for (int i = 1; i < arr.length; i++) {
      // Sirf tab add karein jab current number pichle number se alag ho
      if (arr[i] != arr[i - 1]) {
        cleanResult.add(arr[i]);
      }
    }

    return cleanResult;
  }

  List<int> intersection(List<int> nums1, List<int> nums2) {
    nums1.sort();
    nums2.sort();

    List<int> result = [];
    int i = 0;
    int j = 0;

    // Loop mein saare matching elements daal dein
    while (i < nums1.length && j < nums2.length) {
      if (nums1[i] == nums2[j]) {
        result.add(nums1[i]);
        i++;
        j++;
      } else if (nums1[i] < nums2[j]) {
        i++;
      } else {
        j++;
      }
    }

    // Loop ke baad apna alag function call kar ke duplicates hata dein
    return removeDuplicates(result);
  }
}
