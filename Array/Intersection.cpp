class Solution {
public:
   vector<int> intersection(vector<int>& nums1, vector<int>& nums2) {
        sort(nums1.begin(), nums1.end());
        sort(nums2.begin(), nums2.end());

        vector<int> result;
        int i = 0;
        int j = 0;

        // Loop mein saare matching elements daal dein
        while (i < nums1.size() && j < nums2.size()) {
            if (nums1[i] == nums2[j]) {
                result.push_back(nums1[i]);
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
};



intersection fo arrays
