<?php
class Solution {
    function minQueenMoves($source, $target) {
        $dr = $source[0] - $target[0];
        $dc = $source[1] - $target[1];
        if ($dr == 0 && $dc == 0) return 0;
        if ($dr == 0 || $dc == 0 || abs($dr) == abs($dc)) return 1;
        return 2;
    }
}
?>
