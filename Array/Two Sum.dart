List<int> twoSum(List<int> nums, int target) {
  for (int i = 0; i < nums.length; i++) {
    for (int j = i + 1; j < nums.length; j++) {
      if (nums[i] + nums[j] == target) {
        return [i, j];
      }
    }
  }

  return [];
}

void main() {
  print(twoSum([2, 7, 11, 15], 9)); // Output: [0, 1]
  print(twoSum([3, 2, 4], 6)); // Output: [1, 2]
}

// Humne nums.length built-in property use ki hai,
// jo list ke elements ki total quantity return karti hai.

// Comparison Logic:
// Hum har element ko uske agle elements ke saath compare karte hain.
// Yani i ko fix karke j = i + 1 se aage check karte hain.
// Is tarah same element khud ke saath compare nahi hota,
// aur ek hi pair dobara check nahi hota.

// Return Type:
// Hamare function ki return type List<int> hai.
// Isliye humein integer indexes ki list return karni hai.

// return [];
// Agar koi pair na mile to empty list return hoti hai.

// return [i, j];
// Agar pair mil jaye to uske dono indexes return hote hain.
