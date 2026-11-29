<?php
class Solution {
    function minCost($nums) {
        $n = 0;
        $even = 0;
        $odd = 0;
        $i = 0;
        $x = 0;
        $newEven = 0;
        $n = count($nums);
        $even = 0;
        $odd = 9000000000000000;
        $i = 1;
        while ((($i + 1) < $n)) {
            $x = $nums[$i];
            $newEven = min($even, ($odd + $x));
            $odd = min($odd, ($even + $x));
            $even = $newEven;
            $i = ($i + 1);
        }
        return (($nums[0] + $nums[($n - 1)]) + $even);
    }
}
?>
