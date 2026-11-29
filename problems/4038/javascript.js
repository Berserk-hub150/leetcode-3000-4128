var countSpecialIntegers = function(nums) {
    const counts = Array(101).fill(0);
    for (let i=0; i<nums.length; ++i)
        if (i === 0 || nums[i] !== nums[i-1]) counts[nums[i]]++;
    return counts.filter(c => c === 1).length;
};
