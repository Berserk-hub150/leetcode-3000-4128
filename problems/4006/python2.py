class Solution(object):
    def countValidPrefixes(self, s):
        balance = result = 0
        for c in s:
            balance += 1 if c == '1' else -1
            result += abs(balance) <= 1
        return result
