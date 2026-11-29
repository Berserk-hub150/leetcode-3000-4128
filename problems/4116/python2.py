class Solution(object):
    def assignUmbrella(self,rain):
        a=b=0; ans=[]
        for i,x in enumerate(rain):
            if not x: ans.append('None')
            elif a<=b and i+1<len(rain) and rain[i+1]==1: ans.append('Alice'); a+=1
            else: ans.append('Bob'); b+=1
        return ans
