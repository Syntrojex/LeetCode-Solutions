List<int> productExceptSelf(List<int> nums) {
  int n = nums.length;
  List<int> ans = List.filled(n, 1);

  // Pehle har index ka left product seedha ans mein store karein
  int leftProduct = 1;
  for (int i = 0; i < n; i++) {
    ans[i] = leftProduct;
    leftProduct *= nums[i];
  }

  // Ab peechay se aate hue right product ko seedha ans ke saath multiply karein
  int rightProduct = 1;
  for (int i = n - 1; i >= 0; i--) {
    ans[i] *= rightProduct;
    rightProduct *= nums[i];
  }

  return ans;
}

void main() {
  print(productExceptSelf([1, 2, 3, 4])); // Output: [24, 12, 8, 6]
  print(productExceptSelf([-1, 1, 0, -3, 3])); // Output: [0, 0, 9, 0, 0]
}

/*Approach:
Sab se phele sawal smjhao sawal ye kahta ha k us index ki value k ilawa baqi
sari array ka product ho ga or wo ans me us index pr place ho ga

hum ne ye kai k phele har idnex ko prka us se left k jitne elemnts the un ka
product nikala wo akise nikala wo aise nikala k hum ne product 1 consider kr
liya 0 index se phele ka left product kio k koi elemnt hota hi nhi 0 se phele ab
socha k agar 1 index k liey nikalna ho left to product x 0th index ki value hona
chhaiye aise krte krte left agaya right agaya

end pr answer me us index ka left ro right product mulitply kr k rkh diya
(Dart mein alag left aur right lists banane ki bajaye seedha ans list mein hi dono multiply kar diye hain taake extra memory bach sake)
*/
