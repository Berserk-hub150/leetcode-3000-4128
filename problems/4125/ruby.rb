def find_mirror_exception(nums)
    n = 0
    i = 0
    zwidth = 0
    zbase = 0
    zi = 0
    x = 0
    rev = 0
    qlo = 0
    qhi = 0
    idx = 0
    zmid = 0
    zend = 0
    zj = 0
    zk = 0
    qmid = 0
    a = []
    scratch = []
    n = nums.length
    a = Array.new(n, 0)
    i = 0
    while (i < n)
        a[i] = nums[i]
        i = (i + 1)
    end
    scratch = Array.new(n, 0)
    zwidth = 1
    while (zwidth < n)
        zbase = 0
        while (zbase < n)
            zmid = [n, (zbase + zwidth)].min
            zend = [n, (zbase + (2 * zwidth))].min
            zi = zbase
            zj = zmid
            zk = zbase
            while (zk < zend)
                if ((zj >= zend) || ((zi < zmid) && (a[zi] <= a[zj])))
                    scratch[zk] = a[zi]
                    zi = (zi + 1)
                else
                    scratch[zk] = a[zj]
                    zj = (zj + 1)
                end
                zk = (zk + 1)
            end
            zbase = (zbase + (2 * zwidth))
        end
        zi = 0
        while (zi < n)
            a[zi] = scratch[zi]
            zi = (zi + 1)
        end
        zwidth = (zwidth * 2)
    end
    i = 0
    while (i < n)
        x = nums[i]
        rev = 0
        while (x > 0)
            rev = ((rev * 10) + (x % 10))
            x = (x / 10)
        end
        qlo = 0
        qhi = n
        while (qlo < qhi)
            qmid = ((qlo + qhi) / 2)
            if (a[qmid] < rev)
                qlo = (qmid + 1)
            else
                qhi = qmid
            end
        end
        idx = qlo
        if ((idx == n) || (a[idx] != rev))
            return nums[i]
        end
        i = (i + 1)
    end
    return (-1)
end
