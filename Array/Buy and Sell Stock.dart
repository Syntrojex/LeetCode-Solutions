import 'dart:math';

class Solution {
  int maxProfit(List<int> prices) {
    if (prices.isEmpty) return 0;

    // Pehli aur doosri khareedari ke baad minimum cost (negative mein track karte hain)
    int buy1 = -prices[0];
    int sell1 = 0;
    int buy2 = -prices[0];
    int sell2 = 0;

    for (int i = 1; i < prices.length; i++) {
      int price = prices[i];

      // 1st Transaction: Sabse sasta khareedein aur maximum profit par bechein
      buy1 = max(buy1, -price);
      sell1 = max(sell1, buy1 + price);

      // 2nd Transaction: Pehle profit (sell1) ko istemal kar ke dobara sasta khareedein aur bechein
      buy2 = max(buy2, sell1 - price);
      sell2 = max(sell2, buy2 + price);
    }

    return sell2;
  }
}
