def count_dominant_elements(nums)
  return 1 if nums.length == 1
  (nums[0] >= nums[1] ? 1 : 0) + (nums[-1] >= nums[-2] ? 1 : 0) +
    nums.each_cons(3).count { |a,b,c| 2*b >= a+c }
end
