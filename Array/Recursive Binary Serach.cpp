class Solution {
public:
	int binarySearch(const vector<int>& nums, int target, int start, int end)
	{
		while (start <= end)
		{
			int mid = (start + end) / 2;

			if (nums[mid] > target)
			{
				return binarySearch(nums, target, start, mid - 1);
			}
			else if (nums[mid] < target)
			{
				return binarySearch(nums, target, mid + 1, end);
			}
			else
			{
				return mid;
			}
		}

		return -1;
	}
	int search(vector<int>& nums, int target)
	{
		int start = 0;
		int end = nums.size() - 1;
		return binarySearch(nums, target, start, end);
	}
};
