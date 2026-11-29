<?php
class Solution {
    function maxScore($parent, $op, $score) {
        $n = 0;
        $i = 0;
        $endIndex = 0;
        $p = 0;
        $u = 0;
        $v = 0;
        $tot = 0;
        $mn = 0;
        $head = [];
        $nextEdge = [];
        $order = [];
        $dp = [];
        $n = count($parent);
        $head = array_fill(0, $n, (-1));
        $nextEdge = array_fill(0, $n, (-1));
        $i = 1;
        while (($i < $n)) {
            $p = $parent[$i];
            $nextEdge[$i] = $head[$p];
            $head[$p] = $i;
            $i = ($i + 1);
        }
        $order = array_fill(0, $n, 0);
        $endIndex = 1;
        $i = 0;
        while (($i < $endIndex)) {
            $u = $order[$i];
            $v = $head[$u];
            while (($v >= 0)) {
                $order[$endIndex] = $v;
                $endIndex = ($endIndex + 1);
                $v = $nextEdge[$v];
            }
            $i = ($i + 1);
        }
        $dp = array_fill(0, $n, 0);
        $i = ($n - 1);
        while (($i >= 0)) {
            $u = $order[$i];
            $tot = $score[$u];
            $v = $head[$u];
            $mn = 9000000000000000;
            while (($v >= 0)) {
                $tot = ($tot + $dp[$v]);
                $mn = min($mn, $dp[$v]);
                $v = $nextEdge[$v];
            }
            if (($head[$u] >= 0)) {
                if (($op[$u] == 0)) {
                    $mn = min(0, $mn);
                }
                $tot = ($tot - $mn);
            }
            $dp[$u] = $tot;
            $i = ($i - 1);
        }
        return $dp[0];
    }
}
?>
