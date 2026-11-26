# Przypadek ll: rozwiazanie liniowego (B) nad Q(s,r,mu), podstawienie do (A), GB.
P=[(3,0),(0,3),(-3,-3),(1,0),(-1,-1),(0,1)]
Q=[(0,3),(-3,-3),(3,0),(-1,-1),(0,1),(1,0)]
K=FractionField(PolynomialRing(QQ,'s,r,mu'))
s,r,mu=K.gens()
# niewiadome (B): a,b,a1,h2,h1,h0,m1,m2,m0
rows=[];rhs=[]
for (px,py),(qx,qy) in zip(P,Q):
    u=px+s*py; nq=mu*(qx+r*qy)
    rows.append([px,py,u,nq^2,nq,1,-qx,-qy,-1]); rhs.append(-u^2)
M=matrix(K,rows); bvec=vector(K,rhs)
print("rank M generic", M.rank())
x0=M.solve_right(bvec); Ker=M.right_kernel().basis_matrix()
print("kernel dim",Ker.nrows())
# minory 6x6 M - warunki spadku rzedu
R0=PolynomialRing(QQ,'s,r,mu')
Mp=matrix(R0,[[R0(c) for c in row] for row in rows])
mins=[R0(m) for m in Mp.minors(6)]
Jdeg=R0.ideal(mins)

R=PolynomialRing(QQ,'s,r,mu,t1,t2,t3,g2,g1,g0,w')
s_,r_,mu_,t1,t2,t3,g2,g1,g0,w=R.gens()
phi=lambda e: R(e.numerator()(s_,r_,mu_))/R(e.denominator()(s_,r_,mu_)) if e!=0 else R(0)
sol=[x0[j]+t1*Ker[0,j]+t2*Ker[1,j]+t3*Ker[2,j] for j in range(9)]
# wspolny mianownik
FR=R.fraction_field()
solR=[FR(phi(K(x0[j])))+t1*FR(phi(K(Ker[0,j])))+t2*FR(phi(K(Ker[1,j])))+t3*FR(phi(K(Ker[2,j]))) for j in range(9)]
a,b,a1,h2,h1,h0,m1,m2,m0=solR
den=lcm([R(x.denominator()) for x in solR])
print("mianownik:",den.factor())
eqs=[]
for (px,py),(qx,qy) in zip(P,Q):
    u=px+s_*py; nq=mu_*(qx+r_*qy)
    v=a*px+b*py+u^2+a1*u
    e=FR(u+g2*v^2+g1*v+g0-nq)
    eqs.append(R(e.numerator()))
detb=b-s_*a; deta=m2-r_*m1
nd=FR(w*mu_*g2*h2*detb*deta*den)
eqs.append(R((nd).numerator())-R(nd.denominator()))
I=R.ideal(eqs)
import sys; sys.stdout.flush()
import sys
J=I
Rp=J.ring(); vv=Rp.gens()
E=J.elimination_ideal([vv[0]]+list(vv[2:]))
print("ELIM r mod p:", E.gens())
P=E.gens()[0]; print("FACTOR:", P.factor())
Rr=PolynomialRing(QQ,'r'); Pu=Rr(P.polynomial(vv[1]).change_ring(QQ)) if P.parent().ngens()>1 else Rr(P)
print("ROOTS QQ:", Pu.roots(QQ))
