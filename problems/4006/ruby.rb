def count_valid_prefixes(s)
  b = 0
  s.each_char.count do |c|
    b += c == '1' ? 1 : -1
    b.abs <= 1
  end
end
