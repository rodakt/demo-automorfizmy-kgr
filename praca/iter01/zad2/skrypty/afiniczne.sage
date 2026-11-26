P=[(3,0),(0,3),(-3,-3),(1,0),(-1,-1),(0,1)]
Q=[(0,3),(-3,-3),(3,0),(-1,-1),(0,1),(1,0)]
M=matrix(QQ,[[p[0],p[1],1,-q[0],-q[1]] for p,q in zip(P,Q)])
print("rank [x,y,1,-qx,-qy] =",M.rank(),"(5 => l(p)=m(q) tylko trywialnie)")
