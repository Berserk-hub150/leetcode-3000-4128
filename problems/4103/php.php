<?php
class Solution {
    function canRemoveAll($types, $colors, $groupSize) {
        $n = 0;
        $top = 0;
        $i = 0;
        $t = 0;
        $c = 0;
        $st = [];
        $sc = [];
        $counts = [];
        $n = count($types);
        $st = array_fill(0, $n, 0);
        $sc = array_fill(0, $n, 0);
        $counts = array_fill(0, $n, 0);
        $top = 0;
        $i = 0;
        while (($i < $n)) {
            $t = $types[$i];
            $c = $colors[$i];
            if ((($top == 0) || ($st[($top - 1)] != $t) || ($sc[($top - 1)] != $c))) {
                $st[$top] = $t;
                $sc[$top] = $c;
                $counts[$top] = 0;
                $top = ($top + 1);
            }
            $counts[($top - 1)] = ($counts[($top - 1)] + 1);
            if (($counts[($top - 1)] == $groupSize[$t])) {
                $top = ($top - 1);
            }
            $i = ($i + 1);
        }
        return ($top == 0);
    }
}
?>
