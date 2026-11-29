def count_special_integers(nums)
  counts = Hash.new(0)
  nums.each_with_index { |x,i| counts[x] += 1 if i == 0 || x != nums[i-1] }
  counts.values.count(1)
end
