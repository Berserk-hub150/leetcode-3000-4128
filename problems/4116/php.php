<?php
class Solution {
    function assignUmbrella($rain) {
        $n = 0;
        $a = 0;
        $b = 0;
        $i = 0;
        $out = [];
        $n = count($rain);
        $out = array_fill(0, $n, 0);
        $a = 0;
        $b = 0;
        $i = 0;
        while (($i < $n)) {
            if (($rain[$i] == 0)) {
                $out[$i] = 0;
            } else {
                if ((($a <= $b) && (($i + 1) < $n) && ($rain[($i + 1)] == 1))) {
                    $out[$i] = 1;
                    $a = ($a + 1);
                } else {
                    $out[$i] = 2;
                    $b = ($b + 1);
                }
            }
            $i = ($i + 1);
        }
        $result = [];
        for ($iResult=0; $iResult<$n; ++$iResult) $result[] = ["None","Alice","Bob"][$out[$iResult]];
        return $result;
    }
}
?>
