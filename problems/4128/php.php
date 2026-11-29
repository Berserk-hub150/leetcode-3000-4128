<?php
class Solution {
    function rangeWeightedSum($nums, $queries) {
        $n = 0;
        $i = 0;
        $count = 0;
        $q = 0;
        $j = 0;
        $d = 0;
        $wd = 0;
        $op = 0;
        $l = 0;
        $r = 0;
        $p = 0;
        $total = 0;
        $a = [];
        $s = [];
        $w = [];
        $out = [];
        $n = count($nums);
        $a = array_fill(0, $n, 0);
        $s = array_fill(0, ($n + 1), 0);
        $w = array_fill(0, ($n + 1), 0);
        $i = 0;
        while (($i < $n)) {
            $a[$i] = $nums[$i];
            $j = ($i + 1);
            $d = $a[$i];
            $wd = ($j * $d);
            while (($j <= $n)) {
                $s[$j] = ($s[$j] + $d);
                $w[$j] = ($w[$j] + $wd);
                $j = ($j + ($j & (-$j)));
            }
            $i = ($i + 1);
        }
        $out = array_fill(0, count($queries), 0);
        $count = 0;
        $q = 0;
        while (($q < count($queries))) {
            $op = $queries[$q][0];
            $l = $queries[$q][1];
            $r = $queries[$q][2];
            if (($op == 1)) {
                $d = ($r - $a[$l]);
                $a[$l] = $r;
                $j = ($l + 1);
                $wd = ($j * $d);
                while (($j <= $n)) {
                    $s[$j] = ($s[$j] + $d);
                    $w[$j] = ($w[$j] + $wd);
                    $j = ($j + ($j & (-$j)));
                }
            } else {
                $p = 0;
                $total = 0;
                $j = ($r + 1);
                while (($j > 0)) {
                    $p = ($p + $s[$j]);
                    $total = ($total + $w[$j]);
                    $j = ($j - ($j & (-$j)));
                }
                $j = $l;
                while (($j > 0)) {
                    $p = ($p - $s[$j]);
                    $total = ($total - $w[$j]);
                    $j = ($j - ($j & (-$j)));
                }
                $out[$count] = ($total - ($l * $p));
                $count = ($count + 1);
            }
            $q = ($q + 1);
        }
        return array_slice($out,0,$count);
    }
}
?>
