<?php
class Solution {
    function countSuffix($nums, $target) {
        $n = 0;
        $m = 0;
        $size = 0;
        $i = 0;
        $ks = 0;
        $zwidth = 0;
        $l = 0;
        $r = 0;
        $nonzero = 0;
        $count = 0;
        $lo = 0;
        $zbase = 0;
        $zi = 0;
        $x = 0;
        $qalo = 0;
        $qahi = 0;
        $idx = 0;
        $qblo = 0;
        $qbhi = 0;
        $start = 0;
        $zmid = 0;
        $zend = 0;
        $zj = 0;
        $zk = 0;
        $qamid = 0;
        $qbmid = 0;
        $qclo = 0;
        $qchi = 0;
        $qcmid = 0;
        $seq = [];
        $keys = [];
        $scratch = [];
        $z = [];
        $freq = [];
        $out = [];
        $n = count($nums);
        $m = count($target);
        $size = (($n + $m) + 1);
        $seq = array_fill(0, $size, 0);
        $keys = array_fill(0, ($n + $m), 0);
        $i = 0;
        while (($i < $n)) {
            $seq[$i] = $nums[$i];
            $keys[$i] = $nums[$i];
            $i = ($i + 1);
        }
        $seq[$n] = (-9000000000000000);
        $i = 0;
        while (($i < $m)) {
            $seq[(($n + 1) + $i)] = $target[$i];
            $keys[($n + $i)] = $target[$i];
            $i = ($i + 1);
        }
        $ks = ($n + $m);
        $scratch = array_fill(0, $ks, 0);
        $zwidth = 1;
        while (($zwidth < $ks)) {
            $zbase = 0;
            while (($zbase < $ks)) {
                $zmid = min($ks, ($zbase + $zwidth));
                $zend = min($ks, ($zbase + (2 * $zwidth)));
                $zi = $zbase;
                $zj = $zmid;
                $zk = $zbase;
                while (($zk < $zend)) {
                    if ((($zj >= $zend) || (($zi < $zmid) && ($keys[$zi] <= $keys[$zj])))) {
                        $scratch[$zk] = $keys[$zi];
                        $zi = ($zi + 1);
                    } else {
                        $scratch[$zk] = $keys[$zj];
                        $zj = ($zj + 1);
                    }
                    $zk = ($zk + 1);
                }
                $zbase = ($zbase + (2 * $zwidth));
            }
            $zi = 0;
            while (($zi < $ks)) {
                $keys[$zi] = $scratch[$zi];
                $zi = ($zi + 1);
            }
            $zwidth = ($zwidth * 2);
        }
        $z = array_fill(0, $size, 0);
        $l = 0;
        $r = 0;
        $i = 1;
        while (($i < $size)) {
            if (($i <= $r)) {
                $z[$i] = min((($r - $i) + 1), $z[($i - $l)]);
            }
            while (((($i + $z[$i]) < $size) && ($seq[$z[$i]] == $seq[($i + $z[$i])]))) {
                $z[$i] = ($z[$i] + 1);
            }
            if (((($i + $z[$i]) - 1) > $r)) {
                $l = $i;
                $r = (($i + $z[$i]) - 1);
            }
            $i = ($i + 1);
        }
        $freq = array_fill(0, $ks, 0);
        $nonzero = 0;
        $i = 0;
        while (($i < $n)) {
            $x = $nums[$i];
            $qalo = 0;
            $qahi = $ks;
            while (($qalo < $qahi)) {
                $qamid = intdiv(($qalo + $qahi), 2);
                if (($keys[$qamid] < $x)) {
                    $qalo = ($qamid + 1);
                } else {
                    $qahi = $qamid;
                }
            }
            $idx = $qalo;
            if (($freq[$idx] == 0)) {
                $nonzero = ($nonzero + 1);
            }
            $freq[$idx] = ($freq[$idx] + 1);
            $i = ($i + 1);
        }
        $out = array_fill(0, max(0, (($m - $n) + 1)), 0);
        $count = 0;
        $lo = 0;
        $i = 0;
        while (($i < $m)) {
            $x = $target[$i];
            if ((($i > 0) && ($target[($i - 1)] < $x))) {
                $lo = $i;
            }
            $qblo = 0;
            $qbhi = $ks;
            while (($qblo < $qbhi)) {
                $qbmid = intdiv(($qblo + $qbhi), 2);
                if (($keys[$qbmid] < $x)) {
                    $qblo = ($qbmid + 1);
                } else {
                    $qbhi = $qbmid;
                }
            }
            $idx = $qblo;
            if (($freq[$idx] == 0)) {
                $nonzero = ($nonzero + 1);
            }
            $freq[$idx] = ($freq[$idx] - 1);
            if (($freq[$idx] == 0)) {
                $nonzero = ($nonzero - 1);
            }
            $start = (($i - $n) + 1);
            if (($start >= 0)) {
                if (($nonzero == 0)) {
                    $out[$count] = max(0, ((min($z[(($n + 1) + $start)], ($n - 1)) - max(($lo - $start), 0)) + 1));
                }
                $count = ($count + 1);
                $x = $target[$start];
                $qclo = 0;
                $qchi = $ks;
                while (($qclo < $qchi)) {
                    $qcmid = intdiv(($qclo + $qchi), 2);
                    if (($keys[$qcmid] < $x)) {
                        $qclo = ($qcmid + 1);
                    } else {
                        $qchi = $qcmid;
                    }
                }
                $idx = $qclo;
                if (($freq[$idx] == 0)) {
                    $nonzero = ($nonzero + 1);
                }
                $freq[$idx] = ($freq[$idx] + 1);
                if (($freq[$idx] == 0)) {
                    $nonzero = ($nonzero - 1);
                }
            }
            $i = ($i + 1);
        }
        return array_slice($out,0,$count);
    }
}
?>
