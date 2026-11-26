P=[(3,0),(0,3),(-3,-3),(1,0),(-1,-1),(0,1)]
Qp=[(0,3),(-3,-3),(3,0),(-1,-1),(0,1),(1,0)]
Mq=matrix(QQ,[[q[0] for q in Qp],[q[1] for q in Qp],[1]*6]); K=Mq.right_kernel().basis()
R=PolynomialRing(QQ,'a,b,c,d,e,g'); a,b,c,d,e,g=R.gens()
A=matrix(QQ,[[-1,-1],[-1,0]]); tt=vector(QQ,[0,2])
rs=[]
for p in P:
    x,y=A*vector(QQ,p)+tt
    y=y+a*x^2+b*x; x=x+c*y^2+d*y; y=y+e*x^2+g*x
    rs.append((x,y))
I=R.ideal([sum(k[i]*rs[i][j] for i in range(6)) for k in K for j in range(2)])
J=I.saturation(R.ideal(a*c*e))[0]
print("dim po saturacji", J.dimension())
for comp in J.minimal_associated_primes(): print(comp.dimension(), comp.gens()[:6])
