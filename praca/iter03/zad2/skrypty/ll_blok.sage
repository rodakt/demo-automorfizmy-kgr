import sys, time
# Przypadek ll: r zmienną w ostatnim bloku (porządek blokowy dp,dp) -> I ∩ Q[r] (albo mod p).
p=int(sys.argv[1]); K = QQ if p==0 else GF(p)
P=[(3,0),(0,3),(-3,-3),(1,0),(-1,-1),(0,1)]
Q=[(0,3),(-3,-3),(3,0),(-1,-1),(0,1),(1,0)]
T=TermOrder('degrevlex',15)+TermOrder('degrevlex',1)
R=PolynomialRing(K,'a,b,a1,g0,h0,m1,m2,m0,g1,h1,g2,h2,w,mu,s,r',order=T)
a,b,a1,g0,h0,m1,m2,m0,g1,h1,g2,h2,w,mu,s,r=R.gens()
eqs=[]
for (px,py),(qx,qy) in zip(P,Q):
    u = px+s*py; nq = mu*(qx+r*qy)
    v = a*px+b*py + u^2 + a1*u
    eqs.append(u+g2*v^2+g1*v+g0-nq)
    eqs.append(v+h2*nq^2+h1*nq+h0-(m1*qx+m2*qy+m0))
eqs.append(w*mu*g2*h2*(b-s*a)*(m2-r*m1)-1)
t=time.time(); G=R.ideal(eqs).groebner_basis()
print("p",p,"czas",time.time()-t,"len",len(G),flush=True)
print("G=[1]" if list(G)==[R(1)] else [g for g in G if g.variables()==(r,) or g.is_constant()],flush=True)
