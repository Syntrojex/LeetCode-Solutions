class Solution {
  int mySqrt(int x) {
    int k = 1;
    while (k * k <= x) {
      k++;
    }
    return k - 1;
  }
}
