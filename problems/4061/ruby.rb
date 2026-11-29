def min_queen_moves(source, target)
  dr, dc = source[0] - target[0], source[1] - target[1]
  return 0 if dr == 0 && dc == 0
  return 1 if dr == 0 || dc == 0 || dr.abs == dc.abs
  2
end
