<?php
class Solution {
    function countSuffix($nums, $target) {
        $n = 0;
        $i = 0;
        $zawidth = 0;
        $zbwidth = 0;
        $hi = 0;
        $lo = 0;
        $zabase = 0;
        $zai = 0;
        $zbbase = 0;
        $zbi = 0;
        $zamid = 0;
        $zaend = 0;
        $zaj = 0;
        $zak = 0;
        $zbmid = 0;
        $zbend = 0;
        $zbj = 0;
        $zbk = 0;
        $a = [];
        $b = [];
        $scratchA = [];
        $scratchB = [];
        $n = count($nums);
        $a = array_fill(0, $n, 0);
        $b = array_fill(0, $n, 0);
        $i = 0;
        while (($i < $n)) {
            $a[$i] = $nums[$i];
            $b[$i] = $target[$i];
            $i = ($i + 1);
        }
        $scratchA = array_fill(0, $n, 0);
        $zawidth = 1;
        while (($zawidth < $n)) {
            $zabase = 0;
            while (($zabase < $n)) {
                $zamid = min($n, ($zabase + $zawidth));
                $zaend = min($n, ($zabase + (2 * $zawidth)));
                $zai = $zabase;
                $zaj = $zamid;
                $zak = $zabase;
                while (($zak < $zaend)) {
                    if ((($zaj >= $zaend) || (($zai < $zamid) && ($a[$zai] <= $a[$zaj])))) {
                        $scratchA[$zak] = $a[$zai];
                        $zai = ($zai + 1);
                    } else {
                        $scratchA[$zak] = $a[$zaj];
                        $zaj = ($zaj + 1);
                    }
                    $zak = ($zak + 1);
                }
                $zabase = ($zabase + (2 * $zawidth));
            }
            $zai = 0;
            while (($zai < $n)) {
                $a[$zai] = $scratchA[$zai];
                $zai = ($zai + 1);
            }
            $zawidth = ($zawidth * 2);
        }
        $scratchB = array_fill(0, $n, 0);
        $zbwidth = 1;
        while (($zbwidth < $n)) {
            $zbbase = 0;
            while (($zbbase < $n)) {
                $zbmid = min($n, ($zbbase + $zbwidth));
                $zbend = min($n, ($zbbase + (2 * $zbwidth)));
                $zbi = $zbbase;
                $zbj = $zbmid;
                $zbk = $zbbase;
                while (($zbk < $zbend)) {
                    if ((($zbj >= $zbend) || (($zbi < $zbmid) && ($b[$zbi] <= $b[$zbj])))) {
                        $scratchB[$zbk] = $b[$zbi];
                        $zbi = ($zbi + 1);
                    } else {
                        $scratchB[$zbk] = $b[$zbj];
                        $zbj = ($zbj + 1);
                    }
                    $zbk = ($zbk + 1);
                }
                $zbbase = ($zbbase + (2 * $zbwidth));
            }
            $zbi = 0;
            while (($zbi < $n)) {
                $b[$zbi] = $scratchB[$zbi];
                $zbi = ($zbi + 1);
            }
            $zbwidth = ($zbwidth * 2);
        }
        $i = 0;
        while (($i < $n)) {
            if (($a[$i] != $b[$i])) {
                return 0;
            }
            $i = ($i + 1);
        }
        $hi = ($n - 1);
        $i = 0;
        while (($i < $n)) {
            if (($nums[$i] != $target[$i])) {
                $hi = $i;
                break;
            }
            $i = ($i + 1);
        }
        $lo = 0;
        $i = ($n - 1);
        while (($i > 0)) {
            if (($target[($i - 1)] < $target[$i])) {
                $lo = $i;
                break;
            }
            $i = ($i - 1);
        }
        return max(0, (($hi - $lo) + 1));
    }
}
?>
