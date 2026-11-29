from collections import Counter
class Solution(object):
    def countSuffix(self,nums,target):
        n=len(nums); a=nums+[None]+target; z=[0]*len(a); l=r=0
        for i in range(1,len(a)):
            if i<=r: z[i]=min(r-i+1,z[i-l])
            while i+z[i]<len(a) and a[z[i]]==a[i+z[i]]: z[i]+=1
            if i+z[i]-1>r: l,r=i,i+z[i]-1
        diff=Counter(nums); ans=[]; lo=0
        def update(x,d):
            diff[x]+=d
            if not diff[x]: del diff[x]
        for i,x in enumerate(target):
            if i and target[i-1]<x: lo=i
            update(x,-1); start=i-n+1
            if start<0: continue
            ans.append(max(0,min(z[n+1+start],n-1)-max(lo-start,0)+1) if not diff else 0)
            update(target[start],1)
        return ans
