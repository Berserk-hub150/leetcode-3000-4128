<?php
class Solution {
    function minActivationCost($edges, $values) {
        $n = 0;
        $i = 0;
        $ans = 0;
        $x = 0;
        $b = 0;
        $u = 0;
        $v = 0;
        $w = 0;
        $p = [];
        $best = [];
        $n = count($values);
        $p = array_fill(0, $n, 0);
        $best = array_fill(0, $n, 9000000000000000);
        $i = 0;
        while (($i < $n)) {
            $x = $values[$i];
            $b = 0;
            while (($x > 0)) {
                $x = ($x & ($x - 1));
                $b = (1 - $b);
            }
            $p[$i] = $b;
            $i = ($i + 1);
        }
        $ans = 9000000000000000;
        $i = 0;
        while (($i < count($edges))) {
            $u = $edges[$i][0];
            $v = $edges[$i][1];
            $w = $edges[$i][2];
            if (($p[$u] == $p[$v])) {
                $ans = min($ans, $w);
            } else {
                if (($p[$u] > $p[$v])) {
                    $u = $v;
                }
                $ans = min($ans, ($best[$u] + $w));
                $best[$u] = min($best[$u], $w);
            }
            $i = ($i + 1);
        }
        if (($ans == 9000000000000000)) {
            return (-1);
        }
        return $ans;
    }
}
?>
