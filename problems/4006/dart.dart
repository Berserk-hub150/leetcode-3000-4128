class Solution {
  int countValidPrefixes(String s) {
    int b = 0, ans = 0;
    for (final c in s.codeUnits) {
      b += c == 49 ? 1 : -1;
      if (b.abs() <= 1) ans++;
    }
    return ans;
  }
}
