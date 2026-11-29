<?php
class Solution {
    function countValidPrefixes($s) {
        $b = $ans = 0;
        for ($i = 0; $i < strlen($s); ++$i) {
            $b += $s[$i] === '1' ? 1 : -1;
            if (abs($b) <= 1) ++$ans;
        }
        return $ans;
    }
}
?>
