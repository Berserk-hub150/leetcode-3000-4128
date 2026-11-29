import "dart:math";
class Solution {
    int minSetBits(List<int> nums, int k) {
        int bits = 0;
        int mx = 0;
        int i = 0;
        int size = 0;
        int b = 0;
        int ans = 0;
        int y = 0;
        int x = 0;
        int mask = 0;
        int step = 0;
        int base = 0;
        int c = 0;
        List<int> counts = [];
        List<int> bad = [];
        bits = 1;
        mx = 0;
        i = 0;
        while ((i < nums.length)) {
            mx = max(mx, nums[i]);
            i = (i + 1);
        }
        while (((1 << bits) <= mx)) {
            bits = (bits + 1);
        }
        size = (1 << bits);
        counts = List<int>.filled(bits, 0);
        bad = List<int>.filled(size, 0);
        i = 0;
        while ((i < nums.length)) {
            x = nums[i];
            b = 0;
            mask = 0;
            while ((b < bits)) {
                counts[b] = (counts[b] + ((x >> b) & 1));
                if ((i >= k)) {
                    counts[b] = (counts[b] - ((nums[(i - k)] >> b) & 1));
                }
                if ((counts[b] == k)) {
                    mask = (mask | (1 << b));
                }
                b = (b + 1);
            }
            if ((i >= (k - 1))) {
                if ((mask == 0)) {
                    return (-1);
                }
                bad[mask] = 1;
            }
            i = (i + 1);
        }
        b = 0;
        while ((b < bits)) {
            step = (1 << b);
            base = 0;
            while ((base < size)) {
                i = base;
                while ((i < (base + step))) {
                    bad[(i + step)] = (bad[(i + step)] | bad[i]);
                    i = (i + 1);
                }
                base = (base + (2 * step));
            }
            b = (b + 1);
        }
        ans = bits;
        y = 1;
        while ((y < size)) {
            if ((bad[((size - 1) ^ y)] == 0)) {
                c = 0;
                x = y;
                while ((x > 0)) {
                    x = (x & (x - 1));
                    c = (c + 1);
                }
                ans = min(ans, c);
            }
            y = (y + 1);
        }
        return ans;
    }
}
