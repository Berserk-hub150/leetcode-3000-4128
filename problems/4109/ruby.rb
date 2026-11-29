def count_suffix(nums, target)
    n = 0
    m = 0
    size = 0
    i = 0
    ks = 0
    zwidth = 0
    l = 0
    r = 0
    nonzero = 0
    count = 0
    lo = 0
    zbase = 0
    zi = 0
    x = 0
    qalo = 0
    qahi = 0
    idx = 0
    qblo = 0
    qbhi = 0
    start = 0
    zmid = 0
    zend = 0
    zj = 0
    zk = 0
    qamid = 0
    qbmid = 0
    qclo = 0
    qchi = 0
    qcmid = 0
    seq = []
    keys = []
    scratch = []
    z = []
    freq = []
    out = []
    n = nums.length
    m = target.length
    size = ((n + m) + 1)
    seq = Array.new(size, 0)
    keys = Array.new((n + m), 0)
    i = 0
    while (i < n)
        seq[i] = nums[i]
        keys[i] = nums[i]
        i = (i + 1)
    end
    seq[n] = (-9000000000000000)
    i = 0
    while (i < m)
        seq[((n + 1) + i)] = target[i]
        keys[(n + i)] = target[i]
        i = (i + 1)
    end
    ks = (n + m)
    scratch = Array.new(ks, 0)
    zwidth = 1
    while (zwidth < ks)
        zbase = 0
        while (zbase < ks)
            zmid = [ks, (zbase + zwidth)].min
            zend = [ks, (zbase + (2 * zwidth))].min
            zi = zbase
            zj = zmid
            zk = zbase
            while (zk < zend)
                if ((zj >= zend) || ((zi < zmid) && (keys[zi] <= keys[zj])))
                    scratch[zk] = keys[zi]
                    zi = (zi + 1)
                else
                    scratch[zk] = keys[zj]
                    zj = (zj + 1)
                end
                zk = (zk + 1)
            end
            zbase = (zbase + (2 * zwidth))
        end
        zi = 0
        while (zi < ks)
            keys[zi] = scratch[zi]
            zi = (zi + 1)
        end
        zwidth = (zwidth * 2)
    end
    z = Array.new(size, 0)
    l = 0
    r = 0
    i = 1
    while (i < size)
        if (i <= r)
            z[i] = [((r - i) + 1), z[(i - l)]].min
        end
        while (((i + z[i]) < size) && (seq[z[i]] == seq[(i + z[i])]))
            z[i] = (z[i] + 1)
        end
        if (((i + z[i]) - 1) > r)
            l = i
            r = ((i + z[i]) - 1)
        end
        i = (i + 1)
    end
    freq = Array.new(ks, 0)
    nonzero = 0
    i = 0
    while (i < n)
        x = nums[i]
        qalo = 0
        qahi = ks
        while (qalo < qahi)
            qamid = ((qalo + qahi) / 2)
            if (keys[qamid] < x)
                qalo = (qamid + 1)
            else
                qahi = qamid
            end
        end
        idx = qalo
        if (freq[idx] == 0)
            nonzero = (nonzero + 1)
        end
        freq[idx] = (freq[idx] + 1)
        i = (i + 1)
    end
    out = Array.new([0, ((m - n) + 1)].max, 0)
    count = 0
    lo = 0
    i = 0
    while (i < m)
        x = target[i]
        if ((i > 0) && (target[(i - 1)] < x))
            lo = i
        end
        qblo = 0
        qbhi = ks
        while (qblo < qbhi)
            qbmid = ((qblo + qbhi) / 2)
            if (keys[qbmid] < x)
                qblo = (qbmid + 1)
            else
                qbhi = qbmid
            end
        end
        idx = qblo
        if (freq[idx] == 0)
            nonzero = (nonzero + 1)
        end
        freq[idx] = (freq[idx] - 1)
        if (freq[idx] == 0)
            nonzero = (nonzero - 1)
        end
        start = ((i - n) + 1)
        if (start >= 0)
            if (nonzero == 0)
                out[count] = [0, (([z[((n + 1) + start)], (n - 1)].min - [(lo - start), 0].max) + 1)].max
            end
            count = (count + 1)
            x = target[start]
            qclo = 0
            qchi = ks
            while (qclo < qchi)
                qcmid = ((qclo + qchi) / 2)
                if (keys[qcmid] < x)
                    qclo = (qcmid + 1)
                else
                    qchi = qcmid
                end
            end
            idx = qclo
            if (freq[idx] == 0)
                nonzero = (nonzero + 1)
            end
            freq[idx] = (freq[idx] + 1)
            if (freq[idx] == 0)
                nonzero = (nonzero - 1)
            end
        end
        i = (i + 1)
    end
    return out.take(count)
end
