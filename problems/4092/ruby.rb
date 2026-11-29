def calculate_score(a,b)
  x, y = a.to_s(2).count('1'), b.to_s(2).count('1')
  x >= y ? x*y : y/x
end
