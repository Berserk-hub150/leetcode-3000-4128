<?php
class Solution {
    function findMismatchedSegments($s1, $s2) {
        $n = 0;
        $count = 0;
        $i = 0;
        $j = 0;
        $out = [];
        $n = strlen($s1);
        $out = array_fill(0, (2 * $n), 0);
        $count = 0;
        $i = 0;
        while (($i < $n)) {
            if ((ord($s1[$i]) == ord($s2[$i]))) {
                $i = ($i + 1);
            } else {
                $j = ($i + 1);
                while ((($j < $n) && (ord($s1[$j]) != ord($s2[$j])))) {
                    $j = ($j + 1);
                }
                $out[(2 * $count)] = $i;
                $out[((2 * $count) + 1)] = $j;
                $count = ($count + 1);
                $i = $j;
            }
        }
        $result = [];
        for ($iResult=0; $iResult<$count; ++$iResult) $result[] = [substr($s1,$out[2*$iResult],$out[2*$iResult+1]-$out[2*$iResult]),substr($s2,$out[2*$iResult],$out[2*$iResult+1]-$out[2*$iResult])];
        return $result;
    }
}
?>
