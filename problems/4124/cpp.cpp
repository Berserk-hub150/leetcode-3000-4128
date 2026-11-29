class Solution {
public:
    long long minOperations(vector<int>& nums) {
        long long n = 0;
        long long side = 0;
        long long ans = 0;
        long long i = 0;
        long long top = 0;
        long long cost = 0;
        long long j = 0;
        long long v = 0;
        long long x = 0;
        long long t = 0;
        long long last = 0;
        long long pos = 0;
        long long child = 0;
        long long par = 0;
        vector<long long> lc;
        vector<long long> lh;
        vector<long long> rc;
        vector<long long> rh;
        vector<long long> heap;
        n = ((long long)nums.size());
        if ((n < 3LL)) {
            return -1;
        }
        lc.assign(n, 0LL);
        lh.assign(n, 0LL);
        rc.assign(n, 0LL);
        rh.assign(n, 0LL);
        heap.assign(((2LL * n) + 2LL), 0LL);
        side = 0LL;
        while ((side < 2LL)) {
            top = 0LL;
            cost = 0LL;
            i = 0LL;
            while ((i < n)) {
                j = i;
                if ((side == 1LL)) {
                    j = ((n - 1LL) - i);
                }
                v = (nums[j] - i);
                x = std::max<long long>(1LL, v);
                cost = ((cost + x) - v);
                t = 0LL;
                while ((t < 2LL)) {
                    pos = top;
                    top = (top + 1LL);
                    while ((pos > 0LL)) {
                        par = ((pos - 1LL) / 2LL);
                        if ((heap[par] >= x)) {
                            break;
                        }
                        heap[pos] = heap[par];
                        pos = par;
                    }
                    heap[pos] = x;
                    t = (t + 1LL);
                }
                cost = ((cost + heap[0LL]) - x);
                top = (top - 1LL);
                last = heap[top];
                pos = 0LL;
                while ((((2LL * pos) + 1LL) < top)) {
                    child = ((2LL * pos) + 1LL);
                    if ((((child + 1LL) < top) && (heap[(child + 1LL)] > heap[child]))) {
                        child = (child + 1LL);
                    }
                    if ((heap[child] <= last)) {
                        break;
                    }
                    heap[pos] = heap[child];
                    pos = child;
                }
                heap[pos] = last;
                if ((side == 0LL)) {
                    lc[j] = cost;
                    lh[j] = (heap[0LL] + i);
                } else {
                    rc[j] = cost;
                    rh[j] = (heap[0LL] + i);
                }
                i = (i + 1LL);
            }
            side = (side + 1LL);
        }
        ans = 9223372036854775807LL;
        i = 1LL;
        while (((i + 1LL) < n)) {
            ans = std::min<long long>(ans, ((lc[(i - 1LL)] + rc[(i + 1LL)]) + std::max<long long>(0LL, ((std::max<long long>(lh[(i - 1LL)], rh[(i + 1LL)]) + 1LL) - nums[i]))));
            i = (i + 1LL);
        }
        return ans;
    }
};
