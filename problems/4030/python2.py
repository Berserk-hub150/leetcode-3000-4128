class Solution(object):
    def isPalindromic(self, s):
        bits = ''.join(format(ord(c), '08b') for c in s)
        return bits == bits[::-1]
