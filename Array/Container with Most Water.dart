import 'dart:math';

int maxArea(List<int> height) {
  int maxWater = 0;
  int left = 0;
  int right = height.length - 1;

  while (left < right) {
    int width = right - left;
    int h = min(height[left], height[right]);
    int currWater = width * h;

    maxWater = max(currWater, maxWater);

    if (height[left] < height[right]) {
      left++;
    } else {
      right--;
    }
  }

  return maxWater;
}

void main() {
  print(maxArea([1, 8, 6, 2, 5, 4, 8, 3, 7])); // Output: 49
  print(maxArea([1, 1])); // Output: 1
}
