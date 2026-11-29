function minSetBits(nums: number[], k: number): number {
    let bits = 0;
    let mx = 0;
    let i = 0;
    let size = 0;
    let b = 0;
    let ans = 0;
    let y = 0;
    let x = 0;
    let mask = 0;
    let step = 0;
    let base = 0;
    let c = 0;
    let counts: number[] = [];
    let bad: number[] = [];
    bits = 1;
    mx = 0;
    i = 0;
    while ((i < nums.length)) {
        mx = Math.max(mx, nums[i]);
        i = (i + 1);
    }
    while (((1 << bits) <= mx)) {
        bits = (bits + 1);
    }
    size = (1 << bits);
    counts = Array(bits).fill(0);
    bad = Array(size).fill(0);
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
            if ((counts[b] === k)) {
                mask = (mask | (1 << b));
            }
            b = (b + 1);
        }
        if ((i >= (k - 1))) {
            if ((mask === 0)) {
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
        if ((bad[((size - 1) ^ y)] === 0)) {
            c = 0;
            x = y;
            while ((x > 0)) {
                x = (x & (x - 1));
                c = (c + 1);
            }
            ans = Math.min(ans, c);
        }
        y = (y + 1);
    }
    return ans;
}
