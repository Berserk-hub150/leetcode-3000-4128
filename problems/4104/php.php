<?php
class Solution {
    function countValidSubstrings($s) {
        $a = 0;
        $b = 0;
        $c = 0;
        $ans = 0;
        $i = 0;
        $x = 0;
        $a = (-1);
        $b = (-1);
        $c = (-1);
        $ans = 0;
        $i = 0;
        while (($i < strlen($s))) {
            $x = ord($s[$i]);
            if (($x == 97)) {
                $a = $i;
            } else {
                if (($x == 98)) {
                    $b = $a;
                } else {
                    if (($x == 99)) {
                        $c = $b;
                    }
                }
            }
            $ans = (($ans + $i) - $c);
            $i = ($i + 1);
        }
        return $ans;
    }
}
?>
