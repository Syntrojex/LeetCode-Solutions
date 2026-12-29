class Solution {
  String toHex(int num) {
    if (num == 0) return "0";

    const String hexChars = "0123456789abcdef";
    String result = "";

    // 32-bit signed integer ko unsigned 32-bit mein mask karein (negative numbers ke liye zaroori)
    int n = num & 0xffffffff;

    while (n > 0) {
      // Aakhri 4 bits (0 se 15) nikal kar uska hex character lagayein
      int digit = n & 0xf;
      result = hexChars[digit] + result;

      // 4 bits right shift karein
      n >>= 4;
    }

    return result;
  }
}
