import 'dart:math';

class Solution {
  late double radius;
  late double xCenter;
  late double yCenter;
  final Random _rand = Random();

  // 'num' use karne se LeetCode ke int aur double dono arguments accept ho jayenge
  Solution(num radius, num x_center, num y_center) {
    this.radius = radius.toDouble();
    this.xCenter = x_center.toDouble();
    this.yCenter = y_center.toDouble();
  }

  List<double> randPoint() {
    while (true) {
      double x = (_rand.nextDouble() * 2 - 1) * radius;
      double y = (_rand.nextDouble() * 2 - 1) * radius;

      if (x * x + y * y <= radius * radius) {
        return [xCenter + x, yCenter + y];
      }
    }
  }
}
