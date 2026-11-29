class Solution(object):
    def findDisappearedNumbers(self, nums, lower, upper):
        ans=[]; pre=lower
        for x in sorted(set(nums)):
            if x<lower: continue
            if x>upper: break
            if x>pre: ans.append([pre,x-1])
            pre=x+1
        if pre<=upper: ans.append([pre,upper])
        return ans
