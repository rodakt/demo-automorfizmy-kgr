# F = alpha o t1 o t2 o beta; beta=(l,l''), t2: y+=f(x), t1: x+=g(y), alpha=(n,m)^{-1}
# warunki: (A) f(l(p))+l''(p)=m(q), (B) g(m(q))+l(p)=n(q); l,m ustalone -> uklady liniowe
import itertools, json, random
P=[(3,0),(0,3),(-3,-3),(1,0),(-1,-1),(0,1)]
Q=[(0,3),(-3,-3),(3,0),(-1,-1),(0,1),(1,0)]
def solveA(l,m,df,pts,tpts):
    # unknowns f0..fdf, u1,u2,u0 (l''=u1 x+u2 y+u0)
    rows=[];rhs=[]
    for (p,q) in zip(pts,tpts):
        t=l[0]*p[0]+l[1]*p[1]
        rows.append([t^k for k in range(df+1)]+[p[0],p[1],1]); rhs.append(m[0]*q[0]+m[1]*q[1])
    M=matrix(QQ,rows); b=vector(QQ,rhs)
    try: s=M.solve_right(b)
    except ValueError: return None
    K=M.right_kernel().basis()
    for tr in range(5):
        v=s+sum(QQ(random.randint(-3,3))*k for k in K) if tr else s
        u=(v[df+1],v[df+2])
        if l[0]*u[1]-l[1]*u[0]!=0: return v
    return None
