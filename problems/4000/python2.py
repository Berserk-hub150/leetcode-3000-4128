class Solution(object):
    def largestInteger(self, n, s):
        if s > 9 * n:
            return -1
        q, r = divmod(s, 9)
        return int("9" * q + (str(r) if r else "") + "0" * (n - q - bool(r)))
