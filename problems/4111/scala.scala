object Solution {
    def countConsistent(nums: Array[Int]): Int = {
        var n = 0L
        var ans = 0L
        var i = 0L
        var a = 0L
        var b = 0L
        var j = 0L
        n = nums.length.toLong
        ans = 0L
        i = 0L
        while ((i < n)) {
            a = nums((i).toInt).toLong
            b = a
            j = i
            while ((j < n)) {
                a = (a & nums((j).toInt).toLong)
                b = math.min(b, nums((j).toInt).toLong)
                if ((a == b)) {
                    ans = (ans + 1L)
                }
                j = (j + 1L)
            }
            i = (i + 1L)
        }
        return (ans).toInt
    }
}
