<?php
class Solution {
    function maxRevenue($positions, $revenue, $gap, $boost) {
        $n = 0;
        $i = 0;
        $width = 0;
        $ans = 0;
        $base = 0;
        $lo = 0;
        $hi = 0;
        $left = 0;
        $mid = 0;
        $endIndex = 0;
        $j = 0;
        $k = 0;
        $x = [];
        $a = [];
        $sx = [];
        $sa = [];
        $pre = [];
        $suf = [];
        $n = count($positions);
        $x = array_fill(0, $n, 0);
        $a = array_fill(0, $n, 0);
        $i = 0;
        while (($i < $n)) {
            $x[$i] = $positions[$i];
            $a[$i] = $revenue[$i];
            $i = ($i + 1);
        }
        $sx = array_fill(0, $n, 0);
        $sa = array_fill(0, $n, 0);
        $width = 1;
        while (($width < $n)) {
            $base = 0;
            while (($base < $n)) {
                $mid = min($n, ($base + $width));
                $endIndex = min($n, ($base + (2 * $width)));
                $i = $base;
                $j = $mid;
                $k = $base;
                while (($k < $endIndex)) {
                    if ((($j >= $endIndex) || (($i < $mid) && ($x[$i] <= $x[$j])))) {
                        $sx[$k] = $x[$i];
                        $sa[$k] = $a[$i];
                        $i = ($i + 1);
                    } else {
                        $sx[$k] = $x[$j];
                        $sa[$k] = $a[$j];
                        $j = ($j + 1);
                    }
                    $k = ($k + 1);
                }
                $base = ($base + (2 * $width));
            }
            $i = 0;
            while (($i < $n)) {
                $x[$i] = $sx[$i];
                $a[$i] = $sa[$i];
                $i = ($i + 1);
            }
            $width = ($width * 2);
        }
        $pre = array_fill(0, ($n + 1), 0);
        $suf = array_fill(0, ($n + 1), 0);
        $i = 0;
        while (($i < $n)) {
            $lo = 0;
            $hi = $i;
            while (($lo < $hi)) {
                $mid = intdiv(($lo + $hi), 2);
                if (($x[$mid] <= ($x[$i] - $gap))) {
                    $lo = ($mid + 1);
                } else {
                    $hi = $mid;
                }
            }
            $pre[($i + 1)] = max($pre[$i], ($a[$i] + $pre[$lo]));
            $i = ($i + 1);
        }
        $i = ($n - 1);
        while (($i >= 0)) {
            $lo = ($i + 1);
            $hi = $n;
            while (($lo < $hi)) {
                $mid = intdiv(($lo + $hi), 2);
                if (($x[$mid] < ($x[$i] + $gap))) {
                    $lo = ($mid + 1);
                } else {
                    $hi = $mid;
                }
            }
            $suf[$i] = max($suf[($i + 1)], ($a[$i] + $suf[$lo]));
            $i = ($i - 1);
        }
        $ans = $pre[$n];
        $i = 0;
        while (($i < $n)) {
            $lo = 0;
            $hi = $i;
            while (($lo < $hi)) {
                $mid = intdiv(($lo + $hi), 2);
                if (($x[$mid] <= ($x[$i] - (2 * $gap)))) {
                    $lo = ($mid + 1);
                } else {
                    $hi = $mid;
                }
            }
            $left = $lo;
            $lo = ($i + 1);
            $hi = $n;
            while (($lo < $hi)) {
                $mid = intdiv(($lo + $hi), 2);
                if (($x[$mid] < ($x[$i] + (2 * $gap)))) {
                    $lo = ($mid + 1);
                } else {
                    $hi = $mid;
                }
            }
            $ans = max($ans, (($pre[$left] + ($a[$i] * $boost)) + $suf[$lo]));
            $i = ($i + 1);
        }
        return $ans;
    }
}
?>
