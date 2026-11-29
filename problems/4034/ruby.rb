def min_bishop_moves(source, target)
  dr, dc = source[0] - target[0], source[1] - target[1]
  return -1 if (dr + dc).odd?
  return 1 if dr.abs == dc.abs
  2
end
