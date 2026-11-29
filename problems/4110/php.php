<?php
class Solution {
    function maximumLength($nums, $k) {
        $n = 0;
        $i = 0;
        $zwidth = 0;
        $ans = 0;
        $zbase = 0;
        $zi = 0;
        $x = 0;
        $y = 0;
        $qalo = 0;
        $qahi = 0;
        $idx = 0;
        $qblo = 0;
        $qbhi = 0;
        $j = 0;
        $v = 0;
        $zmid = 0;
        $zend = 0;
        $zj = 0;
        $zk = 0;
        $qamid = 0;
        $qbmid = 0;
        $a = [];
        $scratch = [];
        $dp = [];
        $n = count($nums);
        $a = array_fill(0, $n, 0);
        $i = 0;
        while (($i < $n)) {
            $a[$i] = ($nums[$i] % $k);
            $i = ($i + 1);
        }
        $scratch = array_fill(0, $n, 0);
        $zwidth = 1;
        while (($zwidth < $n)) {
            $zbase = 0;
            while (($zbase < $n)) {
                $zmid = min($n, ($zbase + $zwidth));
                $zend = min($n, ($zbase + (2 * $zwidth)));
                $zi = $zbase;
                $zj = $zmid;
                $zk = $zbase;
                while (($zk < $zend)) {
                    if ((($zj >= $zend) || (($zi < $zmid) && ($a[$zi] <= $a[$zj])))) {
                        $scratch[$zk] = $a[$zi];
                        $zi = ($zi + 1);
                    } else {
                        $scratch[$zk] = $a[$zj];
                        $zj = ($zj + 1);
                    }
                    $zk = ($zk + 1);
                }
                $zbase = ($zbase + (2 * $zwidth));
            }
            $zi = 0;
            while (($zi < $n)) {
                $a[$zi] = $scratch[$zi];
                $zi = ($zi + 1);
            }
            $zwidth = ($zwidth * 2);
        }
        $dp = array_fill(0, $n, 0);
        $ans = 1;
        $i = 0;
        while (($i < $n)) {
            $x = ($nums[$i] % $k);
            $y = (($k - $x) % $k);
            $qalo = 0;
            $qahi = $n;
            while (($qalo < $qahi)) {
                $qamid = intdiv(($qalo + $qahi), 2);
                if (($a[$qamid] < $x)) {
                    $qalo = ($qamid + 1);
                } else {
                    $qahi = $qamid;
                }
            }
            $idx = $qalo;
            $qblo = 0;
            $qbhi = $n;
            while (($qblo < $qbhi)) {
                $qbmid = intdiv(($qblo + $qbhi), 2);
                if (($a[$qbmid] < $y)) {
                    $qblo = ($qbmid + 1);
                } else {
                    $qbhi = $qbmid;
                }
            }
            $j = $qblo;
            $v = 1;
            if ((($j < $n) && ($a[$j] == $y))) {
                $v = ($dp[$j] + 1);
            }
            $dp[$idx] = max($dp[$idx], $v);
            $ans = max($ans, $v);
            $i = ($i + 1);
        }
        return $ans;
    }
}
?>
