<?php
class Solution {
    function largestInteger($n, $s) {
        if ($s > 9 * $n) return -1;
        $result = 0;
        for ($i = 0; $i < $n; ++$i) {
            $digit = min(9, $s);
            $result = $result * 10 + $digit;
            $s -= $digit;
        }
        return $result;
    }
}
?>
