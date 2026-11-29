class Solution {
  int minBishopMoves(List<int> source, List<int> target) {
    final dr = source[0] - target[0], dc = source[1] - target[1];
    if ((dr + dc) % 2 != 0) return -1;
        if (dr.abs() == dc.abs()) return 1;
    return 2;
  }
}
