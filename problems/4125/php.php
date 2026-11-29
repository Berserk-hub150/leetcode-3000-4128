<?php
class Solution {
    function findMirrorException($nums) {
        $n = 0;
        $i = 0;
        $zwidth = 0;
        $zbase = 0;
        $zi = 0;
        $x = 0;
        $rev = 0;
        $qlo = 0;
        $qhi = 0;
        $idx = 0;
        $zmid = 0;
        $zend = 0;
        $zj = 0;
        $zk = 0;
        $qmid = 0;
        $a = [];
        $scratch = [];
        $n = count($nums);
        $a = array_fill(0, $n, 0);
        $i = 0;
        while (($i < $n)) {
            $a[$i] = $nums[$i];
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
        $i = 0;
        while (($i < $n)) {
            $x = $nums[$i];
            $rev = 0;
            while (($x > 0)) {
                $rev = (($rev * 10) + ($x % 10));
                $x = intdiv($x, 10);
            }
            $qlo = 0;
            $qhi = $n;
            while (($qlo < $qhi)) {
                $qmid = intdiv(($qlo + $qhi), 2);
                if (($a[$qmid] < $rev)) {
                    $qlo = ($qmid + 1);
                } else {
                    $qhi = $qmid;
                }
            }
            $idx = $qlo;
            if ((($idx == $n) || ($a[$idx] != $rev))) {
                return $nums[$i];
            }
            $i = ($i + 1);
        }
        return (-1);
    }
}
?>
