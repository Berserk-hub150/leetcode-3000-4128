<?php
class Solution {
    function minRange($a, $b, $c) {
        $lo = 0;
        $hi = 0;
        $mid = 0;
        $lo = min($a, min($b, $c));
        $hi = max($a, max($b, $c));
        $mid = (((($a + $b) + $c) - $lo) - $hi);
        return min(($hi - $lo), $mid);
    }
}
?>
