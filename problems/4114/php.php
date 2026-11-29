<?php
class Solution {
    function countConsistent($nums) {
        $n = 0;
        $top = 0;
        $i = 0;
        $ans = 0;
        $x = 0;
        $right = 0;
        $left = [];
        $st = [];
        $n = count($nums);
        $left = array_fill(0, $n, (-1));
        $st = array_fill(0, $n, 0);
        $top = 0;
        $i = 0;
        while (($i < $n)) {
            $x = $nums[$i];
            while ((($top > 0) && (($nums[$st[($top - 1)]] & $x) == $x))) {
                $top = ($top - 1);
            }
            if (($top > 0)) {
                $left[$i] = $st[($top - 1)];
            }
            $st[$top] = $i;
            $top = ($top + 1);
            $i = ($i + 1);
        }
        $top = 0;
        $ans = 0;
        $i = ($n - 1);
        while (($i >= 0)) {
            $x = $nums[$i];
            while ((($top > 0) && ($nums[$st[($top - 1)]] != $x) && (($nums[$st[($top - 1)]] & $x) == $x))) {
                $top = ($top - 1);
            }
            $right = $n;
            if (($top > 0)) {
                $right = $st[($top - 1)];
            }
            $ans = ($ans + (($i - $left[$i]) * ($right - $i)));
            $st[$top] = $i;
            $top = ($top + 1);
            $i = ($i - 1);
        }
        return $ans;
    }
}
?>
