# Przypadek ll: (B) liniowo -> parametry t1,t2,t3; (A) liniowe w g -> minory 4x4 macierzy [v^2,v,1,n(q)-u].
# GB minorow + warunki niezdegenerowania (mu, mianownik, detb, deta przez zmienna w) nad Q(r).
import sys
P=[(3,0),(0,3),(-3,-3),(1,0),(-1,-1),(0,1)]
Q=[(0,3),(-3,-3),(3,0),(-1,-1),(0,1),(1,0)]
K=FractionField(PolynomialRing(QQ,'s,r,mu')); s,r,mu=K.gens()
rows=[];rhs=[]
for (px,py),(qx,qy) in zip(P,Q):
    u=px+s*py; nq=mu*(qx+r*qy)
    rows.append([px,py,u,nq^2,nq,1,-qx,-qy,-1]); rhs.append(-u^2)
M=matrix(K,rows); x0=M.solve_right(vector(K,rhs)); Ker=M.right_kernel().basis_matrix()
A=PolynomialRing(QQ,'r'); FA=A.fraction_field()
R=PolynomialRing(FA,'s,mu,t1,t2,t3,w',order='degrevlex'); s_,mu_,t1,t2,t3,w=R.gens(); r_=R(FA.gen())
FR=R.fraction_field()
def phi(e):
    e=K(e); return FR(e.numerator()(s_,r_,mu_))/FR(e.denominator()(s_,r_,mu_))
sol=[phi(x0[j])+t1*phi(Ker[0,j])+t2*phi(Ker[1,j])+t3*phi(Ker[2,j]) for j in range(9)]
a,b,a1,h2,h1,h0,m1,m2,m0=sol
den=lcm([R(x.denominator()) for x in sol])
print("mianownik:",den.factor()); sys.stdout.flush()
rowsA=[]
for (px,py),(qx,qy) in zip(P,Q):
    u=px+s_*py; nq=mu_*(qx+r_*qy)
    v=a*px+b*py+u^2+a1*u
    rowsA.append([v^2,v,FR(1),nq-u])
MA=matrix(FR,rowsA)
mins=[R((m*den^9).numerator()) for m in MA.minors(4)]  # mnozenie przez potege mianownika
mins=[m for m in mins if m!=0]
print("liczba minorow",len(mins)); sys.stdout.flush()
nd=FR(w*mu_*den*(b-s_*a)*(m2-r_*m1))
mins.append(R(nd.numerator())-R(nd.denominator()))
G=R.ideal(mins).groebner_basis('singular:std')
print("GB nad Q(r):", list(G) if len(G)<6 else len(G)); sys.stdout.flush()
