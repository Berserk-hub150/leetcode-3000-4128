<?php
class Solution {
    function aggregateTimeSeries($series1, $series2) {
        $i = $j = 0;
        $result = [];
        $m = count($series1);
        $n = count($series2);
        while ($i < $m && $j < $n) {
            [$a, $x] = $series1[$i];
            [$b, $y] = $series2[$j];
            $result[] = [min($a, $b), $x + $y];
            if ($a <= $b) ++$i;
            if ($b <= $a) ++$j;
        }
        while ($i < $m) $result[] = $series1[$i++];
        while ($j < $n) $result[] = $series2[$j++];
        return $result;
    }
}
?>
