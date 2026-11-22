class Solution {
public:
    bool checkString(string s) {
        bool foundB = false;

        for (char c : s) {
            if (c == 'b') {
                foundB = true;
            } else if (foundB == true) // yani check kia k kia b phele hi to nhi
                                       // agaya agar agay to false kio k all A
                                       // phele ane chhaiey B se
            {
                return false;
            }
        }

        return true;
    }
};
