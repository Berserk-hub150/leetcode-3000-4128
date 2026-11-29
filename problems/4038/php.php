<?php
class Solution {
    function countSpecialIntegers($nums) {
        $counts = array_fill(0, 101, 0);
        foreach ($nums as $i => $x)
            if ($i == 0 || $x != $nums[$i-1]) ++$counts[$x];
        return count(array_filter($counts, fn($c) => $c == 1));
    }
}
?>
