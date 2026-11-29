class Solution {
  int calculateScore(int a, int b) {
    int bits(int n) {
      int c=0;
      while (n != 0) { n &= n-1; c++; }
      return c;
    }
    final x=bits(a), y=bits(b);
    return x >= y ? x*y : y~/x;
  }
}
