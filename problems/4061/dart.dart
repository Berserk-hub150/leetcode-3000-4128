class Solution {
  int minQueenMoves(List<int> source, List<int> target) {
    final dr = source[0] - target[0], dc = source[1] - target[1];
    if (dr == 0 && dc == 0) return 0;
        if (dr == 0 || dc == 0 || dr.abs() == dc.abs()) return 1;
    return 2;
  }
}
