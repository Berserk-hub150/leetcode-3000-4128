class Solution(object):
    def repeatedStringMatch(self,a,b,x,y):
        n,m=len(a),len(b); u,v=n,m
        while v: u,v=v,u%v
        length=min(m*y,n+m-u)
        count=min(u if length==n+m-u else n,n*x-m*y+1)
        if count<=0: return False
        p=''.join(b[i%m] for i in range(length)); f=[0]*length; j=0
        for i in range(1,length):
            while j and p[i]!=p[j]: j=f[j-1]
            if p[i]==p[j]: j+=1
            f[i]=j
        j=0
        for i in range(length+count-1):
            c=a[i%n]
            while j and c!=p[j]: j=f[j-1]
            if c==p[j]: j+=1
            if j==length: return True
        return False
