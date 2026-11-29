def sum_of_good_integers(n, k)
    modulus = 0
    hi = 0
    lo = 0
    weight = 0
    ans = 0
    side = 0
    bound = 0
    ct0 = 0
    ct1 = 0
    sum0 = 0
    sum1 = 0
    w = 0
    total = 0
    bn = 0
    bv = 0
    nct0 = 0
    nct1 = 0
    nsum0 = 0
    nsum1 = 0
    tight = 0
    cnt = 0
    up = 0
    cur = 0
    val = 0
    modulus = 1000000007
    hi = (n + k)
    lo = ([1, (n - k)].max - 1)
    weight = 1
    while ((weight * 2) <= hi)
        weight = (weight * 2)
    end
    ans = 0
    side = 0
    while (side < 2)
        bound = hi
        if (side == 1)
            bound = lo
        end
        ct0 = 0
        ct1 = 1
        sum0 = 0
        sum1 = 0
        w = weight
        while (w > 0)
            bn = ((n / w) % 2)
            bv = ((bound / w) % 2)
            nct0 = 0
            nct1 = 0
            nsum0 = 0
            nsum1 = 0
            tight = 0
            while (tight < 2)
                cnt = ct0
                total = sum0
                up = 1
                if (tight == 1)
                    cnt = ct1
                    total = sum1
                    up = bv
                end
                cur = 0
                while (cur <= up)
                    if ((cur == 0) || (bn == 0))
                        val = ((total + ((cnt * ((cur * w) % modulus)) % modulus)) % modulus)
                        if ((tight == 1) && (cur == up))
                            nct1 = ((nct1 + cnt) % modulus)
                            nsum1 = ((nsum1 + val) % modulus)
                        else
                            nct0 = ((nct0 + cnt) % modulus)
                            nsum0 = ((nsum0 + val) % modulus)
                        end
                    end
                    cur = (cur + 1)
                end
                tight = (tight + 1)
            end
            ct0 = nct0
            ct1 = nct1
            sum0 = nsum0
            sum1 = nsum1
            w = (w / 2)
        end
        total = ((sum0 + sum1) % modulus)
        if (side == 0)
            ans = total
        else
            ans = (((ans - total) + modulus) % modulus)
        end
        side = (side + 1)
    end
    return ans
end
