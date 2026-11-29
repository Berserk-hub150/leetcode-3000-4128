def largest_integer(n, s)
  return -1 if s > n * 9
  q, r = s.divmod(9)
  ('9' * q + (r.zero? ? '' : r.to_s)).ljust(n, '0').to_i
end
