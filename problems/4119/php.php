<?php
class Solution {
    function minSetBits($nums, $k) {
        $bits = 0;
        $mx = 0;
        $i = 0;
        $size = 0;
        $b = 0;
        $ans = 0;
        $y = 0;
        $x = 0;
        $mask = 0;
        $step = 0;
        $base = 0;
        $c = 0;
        $counts = [];
        $bad = [];
        $bits = 1;
        $mx = 0;
        $i = 0;
        while (($i < count($nums))) {
            $mx = max($mx, $nums[$i]);
            $i = ($i + 1);
        }
        while (((1 << $bits) <= $mx)) {
            $bits = ($bits + 1);
        }
        $size = (1 << $bits);
        $counts = array_fill(0, $bits, 0);
        $bad = array_fill(0, $size, 0);
        $i = 0;
        while (($i < count($nums))) {
            $x = $nums[$i];
            $b = 0;
            $mask = 0;
            while (($b < $bits)) {
                $counts[$b] = ($counts[$b] + (($x >> $b) & 1));
                if (($i >= $k)) {
                    $counts[$b] = ($counts[$b] - (($nums[($i - $k)] >> $b) & 1));
                }
                if (($counts[$b] == $k)) {
                    $mask = ($mask | (1 << $b));
                }
                $b = ($b + 1);
            }
            if (($i >= ($k - 1))) {
                if (($mask == 0)) {
                    return (-1);
                }
                $bad[$mask] = 1;
            }
            $i = ($i + 1);
        }
        $b = 0;
        while (($b < $bits)) {
            $step = (1 << $b);
            $base = 0;
            while (($base < $size)) {
                $i = $base;
                while (($i < ($base + $step))) {
                    $bad[($i + $step)] = ($bad[($i + $step)] | $bad[$i]);
                    $i = ($i + 1);
                }
                $base = ($base + (2 * $step));
            }
            $b = ($b + 1);
        }
        $ans = $bits;
        $y = 1;
        while (($y < $size)) {
            if (($bad[(($size - 1) ^ $y)] == 0)) {
                $c = 0;
                $x = $y;
                while (($x > 0)) {
                    $x = ($x & ($x - 1));
                    $c = ($c + 1);
                }
                $ans = min($ans, $c);
            }
            $y = ($y + 1);
        }
        return $ans;
    }
}
?>
