func minCost(nums []int) int64 {
    var n int64
    var even int64
    var odd int64
    var i int64
    var x int64
    var newEven int64
    n = int64(len(nums))
    even = 0
    odd = 9000000000000000
    i = 1
    for ((i + 1) < n) {
        x = int64(nums[i])
        newEven = min(even, (odd + x))
        odd = min(odd, (even + x))
        even = newEven
        i = (i + 1)
    }
    return ((int64(nums[0]) + int64(nums[(n - 1)])) + even)
}
