<?php
class Solution {
    function isPalindromic($s) {
        $bits = '';
        for ($i=0; $i<strlen($s); ++$i) $bits .= sprintf('%08b', ord($s[$i]));
        return $bits === strrev($bits);
    }
}
?>
