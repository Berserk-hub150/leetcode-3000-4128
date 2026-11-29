<?php
class Solution {
    function findDisappearedNumbers($nums, $lower, $upper) {
        $n = 0;
        $i = 0;
        $zwidth = 0;
        $count = 0;
        $pre = 0;
        $zbase = 0;
        $zi = 0;
        $x = 0;
        $zmid = 0;
        $zend = 0;
        $zj = 0;
        $zk = 0;
        $a = [];
        $scratch = [];
        $out = [];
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
        $out = array_fill(0, (2 * ($n + 1)), 0);
        $count = 0;
        $pre = $lower;
        $i = 0;
        while (($i < $n)) {
            $x = $a[$i];
            if ((($x >= $lower) && ($x <= $upper))) {
                if (($x > $pre)) {
                    $out[(2 * $count)] = $pre;
                    $out[((2 * $count) + 1)] = ($x - 1);
                    $count = ($count + 1);
                }
                $pre = max($pre, ($x + 1));
            }
            $i = ($i + 1);
        }
        if (($pre <= $upper)) {
            $out[(2 * $count)] = $pre;
            $out[((2 * $count) + 1)] = $upper;
            $count = ($count + 1);
        }
        $result = [];
        for ($iResult=0; $iResult<$count; ++$iResult) $result[] = [$out[2*$iResult],$out[2*$iResult+1]];
        return $result;
    }
}
?>
