def peak_valley_difference(nums)
  nums.each_cons(3).sum do |a,b,c|
    if a < b && b > c
      b
    elsif a > b && b < c
      -b
    else
      0
    end
  end
end
