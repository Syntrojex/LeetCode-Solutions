bool containsDuplicate(List<int> nums) {
  nums.sort();

  for (int i = 1; i < nums.length; i++) {
    if (nums[i] == nums[i - 1]) {
      return true;
    }
  }

  return false;
}

void main() {
  print(containsDuplicate([1, 2, 3, 1])); // Output: true
  print(containsDuplicate([1, 2, 3, 4])); // Output: false
}
