class Solution {
  bool isPalindromic(String s) {
    final a = s.codeUnits;
    for (int i=0; i<a.length; ++i) {
      for (int b=0; b<8; ++b) {
        if (((a[i] >> b)&1) != ((a[a.length-1-i] >> (7-b))&1)) return false;
      }
    }
    return true;
  }
}
