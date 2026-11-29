function minOperations(nums: number[]): number {
    let n = 0;
    let side = 0;
    let ans = 0n;
    let i = 0;
    let top = 0;
    let cost = 0n;
    let j = 0;
    let v = 0;
    let x = 0;
    let t = 0;
    let last = 0;
    let pos = 0;
    let child = 0;
    let par = 0;
    let lc: bigint[] = [];
    let lh: number[] = [];
    let rc: bigint[] = [];
    let rh: number[] = [];
    let heap: number[] = [];
    n = nums.length;
    if ((n < 3)) {
        return (-1);
    }
    lc = Array(n).fill(0n);
    lh = Array(n).fill(0);
    rc = Array(n).fill(0n);
    rh = Array(n).fill(0);
    heap = Array(((2 * n) + 2)).fill(0);
    side = 0;
    while ((side < 2)) {
        top = 0;
        cost = 0n;
        i = 0;
        while ((i < n)) {
            j = i;
            if ((side === 1)) {
                j = ((n - 1) - i);
            }
            v = (nums[j] - i);
            x = Math.max(1, v);
            cost += BigInt(x - v);
            t = 0;
            while ((t < 2)) {
                pos = top;
                top = (top + 1);
                while ((pos > 0)) {
                    par = Math.trunc((pos - 1) / 2);
                    if ((heap[par] >= x)) {
                        break;
                    }
                    heap[pos] = heap[par];
                    pos = par;
                }
                heap[pos] = x;
                t = (t + 1);
            }
            cost += BigInt(heap[0] - x);
            top = (top - 1);
            last = heap[top];
            pos = 0;
            while ((((2 * pos) + 1) < top)) {
                child = ((2 * pos) + 1);
                if ((((child + 1) < top) && (heap[(child + 1)] > heap[child]))) {
                    child = (child + 1);
                }
                if ((heap[child] <= last)) {
                    break;
                }
                heap[pos] = heap[child];
                pos = child;
            }
            heap[pos] = last;
            if ((side === 0)) {
                lc[j] = cost;
                lh[j] = (heap[0] + i);
            } else {
                rc[j] = cost;
                rh[j] = (heap[0] + i);
            }
            i = (i + 1);
        }
        side = (side + 1);
    }
    ans = 9223372036854775807n;
    i = 1;
    while (((i + 1) < n)) {
        const candidate = lc[i-1] + rc[i+1] + BigInt(Math.max(0, Math.max(lh[i-1], rh[i+1]) + 1 - nums[i]));
        if (candidate < ans) ans = candidate;
        i = (i + 1);
    }
    return Number(ans);
}
