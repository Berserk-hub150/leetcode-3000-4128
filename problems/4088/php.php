<?php
class Solution {
    function peakValleyDifference($nums) {
        $ans = 0;
        for ($i = 1; $i + 1 < count($nums); ++$i) {
            $a = $nums[$i-1]; $b = $nums[$i]; $c = $nums[$i+1];
            if ($a < $b && $b > $c) $ans += $b;
            elseif ($a > $b && $b < $c) $ans -= $b;
        }
        return $ans;
    }
}
?>
