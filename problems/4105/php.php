<?php
class Solution {
    function repeatedStringMatch($a, $b, $x, $y) {
        $n = 0;
        $m = 0;
        $u = 0;
        $v = 0;
        $length = 0;
        $count = 0;
        $i = 0;
        $j = 0;
        $t = 0;
        $f = [];
        $n = strlen($a);
        $m = strlen($b);
        $u = $n;
        $v = $m;
        while (($v > 0)) {
            $t = ($u % $v);
            $u = $v;
            $v = $t;
        }
        $length = min(($m * $y), (($n + $m) - $u));
        $count = $n;
        if (($length == (($n + $m) - $u))) {
            $count = $u;
        }
        $count = min($count, ((($n * $x) - ($m * $y)) + 1));
        if (($count <= 0)) {
            return false;
        }
        if (($length == 0)) {
            return true;
        }
        $f = array_fill(0, $length, 0);
        $i = 1;
        $j = 0;
        while (($i < $length)) {
            while ((($j > 0) && (ord($b[($i % $m)]) != ord($b[($j % $m)])))) {
                $j = $f[($j - 1)];
            }
            if ((ord($b[($i % $m)]) == ord($b[($j % $m)]))) {
                $j = ($j + 1);
            }
            $f[$i] = $j;
            $i = ($i + 1);
        }
        $j = 0;
        $i = 0;
        while (($i < (($length + $count) - 1))) {
            while ((($j > 0) && (ord($a[($i % $n)]) != ord($b[($j % $m)])))) {
                $j = $f[($j - 1)];
            }
            if ((ord($a[($i % $n)]) == ord($b[($j % $m)]))) {
                $j = ($j + 1);
            }
            if (($j == $length)) {
                return true;
            }
            $i = ($i + 1);
        }
        return false;
    }
}
?>
