import time
# Włókno generyczne po r: GB nad ciałem GF(32003)(r), s zmienną.
P=[(3,0),(0,3),(-3,-3),(1,0),(-1,-1),(0,1)]
Q=[(0,3),(-3,-3),(3,0),(-1,-1),(0,1),(1,0)]
F=FractionField(PolynomialRing(GF(32003),'r')); r=F.gen()
R=PolynomialRing(F,'a,b,a1,g0,h0,m1,m2,m0,g1,h1,g2,h2,w,mu,s',order='degrevlex')
a,b,a1,g0,h0,m1,m2,m0,g1,h1,g2,h2,w,mu,s=R.gens()
eqs=[]
for (px,py),(qx,qy) in zip(P,Q):
    u = px+s*py; nq = mu*(qx+r*qy)
    v = a*px+b*py + u^2 + a1*u
    eqs.append(u+g2*v^2+g1*v+g0-nq)
    eqs.append(v+h2*nq^2+h1*nq+h0-(m1*qx+m2*qy+m0))
eqs.append(w*mu*g2*h2*(b-s*a)*(m2-r*m1)-1)
t=time.time(); G=R.ideal(eqs).groebner_basis()
print("Q(r): czas",time.time()-t,"G=",list(G)[:5],flush=True)
