<?php
class Solution {
    function minCost($n, $colors, $edges) {
        $i = 0;
        $endIndex = 0;
        $total = 0;
        $mn = 0;
        $u = 0;
        $v = 0;
        $e = 0;
        $head = [];
        $to = [];
        $nextEdge = [];
        $parent = [];
        $order = [];
        $size = [];
        $dp = [];
        $head = array_fill(0, $n, (-1));
        $to = array_fill(0, (2 * count($edges)), 0);
        $nextEdge = array_fill(0, (2 * count($edges)), 0);
        $i = 0;
        while (($i < count($edges))) {
            $u = $edges[$i][0];
            $v = $edges[$i][1];
            $to[(2 * $i)] = $v;
            $nextEdge[(2 * $i)] = $head[$u];
            $head[$u] = (2 * $i);
            $to[((2 * $i) + 1)] = $u;
            $nextEdge[((2 * $i) + 1)] = $head[$v];
            $head[$v] = ((2 * $i) + 1);
            $i = ($i + 1);
        }
        $parent = array_fill(0, $n, (-2));
        $order = array_fill(0, $n, 0);
        $parent[0] = (-1);
        $endIndex = 1;
        $i = 0;
        while (($i < $endIndex)) {
            $u = $order[$i];
            $e = $head[$u];
            while (($e >= 0)) {
                $v = $to[$e];
                if (($parent[$v] == (-2))) {
                    $parent[$v] = $u;
                    $order[$endIndex] = $v;
                    $endIndex = ($endIndex + 1);
                }
                $e = $nextEdge[$e];
            }
            $i = ($i + 1);
        }
        $size = array_fill(0, $n, 1);
        $dp = array_fill(0, $n, 0);
        $total = 0;
        $mn = 0;
        $i = ($n - 1);
        while (($i >= 0)) {
            $u = $order[$i];
            $e = $head[$u];
            while (($e >= 0)) {
                $v = $to[$e];
                if (($parent[$v] == $u)) {
                    $size[$u] = ($size[$u] + $size[$v]);
                    $dp[$u] = ($dp[$u] + min(0, $dp[$v]));
                }
                $e = $nextEdge[$e];
            }
            if ((ord($colors[$u]) == 82)) {
                $total = ($total + $size[$u]);
                $dp[$u] = ($dp[$u] - $size[$u]);
            } else {
                $dp[$u] = ($dp[$u] + $size[$u]);
            }
            $mn = min($mn, $dp[$u]);
            $i = ($i - 1);
        }
        return ($total + $mn);
    }
}
?>
