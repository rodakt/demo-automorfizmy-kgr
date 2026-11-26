# Przypadki ly, yl, yy klasy (2,2,2) BEZ normalizacji: wszystkie stale i skale jako niewiadome.
# F = alpha o T_y(f3) o T_x(g) o T_y(f1) o beta, beta=(l,l'), alpha^{-1}=(n,m).
import sys
P=[(3,0),(0,3),(-3,-3),(1,0),(-1,-1),(0,1)]
Q=[(0,3),(-3,-3),(3,0),(-1,-1),(0,1),(1,0)]
case=sys.argv[1]
R=PolynomialRing(QQ,'lam,s,c,a,b,e,k2,k1,k0,g2,g1,g0,mu,r,d,h2,h1,h0,m1,m2,m0,w',order='degrevlex')
lam,s,c,a,b,e,k2,k1,k0,g2,g1,g0,mu,r,d,h2,h1,h0,m1,m2,m0,w=R.gens()
eqs=[]
for (px,py),(qx,qy) in zip(P,Q):
    u  = lam*(px+s*py)+c if case[0]=='l' else lam*py+c
    nq = mu*(qx+r*qy)+d  if case[1]=='l' else mu*qy+d
    v = a*px+b*py+e + k2*u^2+k1*u+k0
    eqs.append(u+g2*v^2+g1*v+g0-nq)
    eqs.append(v+h2*nq^2+h1*nq+h0-(m1*qx+m2*qy+m0))
detb = lam*(b-s*a) if case[0]=='l' else -lam*a
deta = mu*(m2-r*m1) if case[1]=='l' else -mu*m1
eqs.append(w*k2*g2*h2*detb*deta-1)
I=R.ideal(eqs)+R.ideal([c,e,k0])
if case[0]!='l': I=I+R.ideal([s])
if case[1]!='l': I=I+R.ideal([r])
G=I.groebner_basis()
print(case,"GB",list(G) if len(G)<10 else len(G))
