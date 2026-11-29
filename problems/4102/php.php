<?php
class Solution {
    function countValidSubstrings($s) {
        $ans = 0;
        $last = 0;
        $i = 0;
        $ans = 0;
        $last = (-1);
        $i = 0;
        while (($i < strlen($s))) {
            if ((($i >= 2) && (ord($s[($i - 2)]) == 97) && (ord($s[($i - 1)]) == 98) && (ord($s[$i]) == 99))) {
                $last = ($i - 2);
            }
            $ans = (($ans + $i) - $last);
            $i = ($i + 1);
        }
        return $ans;
    }
}
?>
