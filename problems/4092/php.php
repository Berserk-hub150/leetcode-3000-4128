<?php
class Solution {
    function calculateScore($a, $b) {
        $x = substr_count(decbin($a), '1');
        $y = substr_count(decbin($b), '1');
        return $x >= $y ? $x*$y : intdiv($y,$x);
    }
}
?>
