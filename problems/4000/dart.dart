class Solution {
  int largestInteger(int n, int s) {
    if (s > 9 * n) return -1;
    int result = 0;
    for (int i = 0; i < n; ++i) {
      final digit = s < 9 ? s : 9;
      result = 10 * result + digit;
      s -= digit;
    }
    return result;
  }
}
