def is_palindromic(s)
  bits = s.bytes.map { |c| format('%08b', c) }.join
  bits == bits.reverse
end
