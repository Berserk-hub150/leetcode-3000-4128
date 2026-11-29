<?php
class Solution {
    function countConsistent($nums) {
        $n = 0;
        $ans = 0;
        $i = 0;
        $a = 0;
        $b = 0;
        $j = 0;
        $n = count($nums);
        $ans = 0;
        $i = 0;
        while (($i < $n)) {
            $a = $nums[$i];
            $b = $a;
            $j = $i;
            while (($j < $n)) {
                $a = ($a & $nums[$j]);
                $b = min($b, $nums[$j]);
                if (($a == $b)) {
                    $ans = ($ans + 1);
                }
                $j = ($j + 1);
            }
            $i = ($i + 1);
        }
        return $ans;
    }
}
?>
