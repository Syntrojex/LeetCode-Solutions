class Solution {
  bool isLongPressedName(String name, String typed) {
    int i = 0; // 'name' ka pointer
    int j = 0; // 'typed' ka pointer

    while (j < typed.length) {
      // Case 1: Agar dono characters match karein to dono pointers aage barhayein
      if (i < name.length && name[i] == typed[j]) {
        i++;
        j++;
      }
      // Case 2: Agar match na karein lekin 'typed[j]' pichle character ka long-press ho
      else if (j > 0 && typed[j] == typed[j - 1]) {
        j++;
      }
      // Case 3: Koi ghalat extra character type ho gaya hai
      else {
        return false;
      }
    }

    // Check karein ke 'name' ke saare characters cover ho gaye hain ya nahi
    return i == name.length;
  }
}
