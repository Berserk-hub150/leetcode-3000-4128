<?php
class Solution {
    function countValidStrings($n, $k) {
        $modulus = 0;
        $first = 0;
        $ans = 0;
        $side = 0;
        $a = 0;
        $exp = 0;
        $modulus = 1000000007;
        $first = min($n, $k);
        $ans = 1;
        $side = 0;
        while (($side < 2)) {
            $a = 26;
            $exp = $first;
            if (($side == 1)) {
                $a = 25;
                $exp = ($n - $first);
            }
            while (($exp > 0)) {
                if ((($exp % 2) == 1)) {
                    $ans = (($ans * $a) % $modulus);
                }
                $a = (($a * $a) % $modulus);
                $exp = intdiv($exp, 2);
            }
            $side = ($side + 1);
        }
        return $ans;
    }
}
?>
