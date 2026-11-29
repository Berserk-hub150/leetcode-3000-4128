<?php
class Solution {
    function countDominantElements($nums) {
        $n = count($nums);
        if ($n == 1) return 1;
        $ans = (int)($nums[0] >= $nums[1]) + (int)($nums[$n-1] >= $nums[$n-2]);
        for ($i=1; $i<$n-1; ++$i)
            if (2*$nums[$i] >= $nums[$i-1]+$nums[$i+1]) ++$ans;
        return $ans;
    }
}
?>
