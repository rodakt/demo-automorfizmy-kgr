import sys
P=[(3,0),(0,3),(-3,-3),(1,0),(-1,-1),(0,1)]
Q=[(0,3),(-3,-3),(3,0),(-1,-1),(0,1),(1,0)]
case=sys.argv[1]  # "ll" l=x+s*y,n=x+r*y ; "ly" l=x+sy,n=y ; "yl"; "yy"
R=PolynomialRing(QQ,'s,r,mu,a,b,a1,g2,g1,g0,h2,h1,h0,m1,m2,m0,w',order='degrevlex')
s,r,mu,a,b,a1,g2,g1,g0,h2,h1,h0,m1,m2,m0,w=R.gens()
eqs=[]
for (px,py),(qx,qy) in zip(P,Q):
    u = px+s*py if case[0]=='l' else py
    nq = mu*(qx+r*qy) if case[1]=='l' else mu*qy
    v = a*px+b*py + u^2 + a1*u
    eqs.append(u+g2*v^2+g1*v+g0-nq)
    eqs.append(v+h2*nq^2+h1*nq+h0-(m1*qx+m2*qy+m0))
detb = (b - s*a) if case[0]=='l' else (-a)   # beta=(l,l'): l=x+sy -> det [[1,s],[a,b]]; l=y -> [[0,1],[a,b]]
deta = (m2-r*m1) if case[1]=='l' else (-m1)
eqs.append(w*mu*g2*h2*detb*deta-1)
I=R.ideal(eqs)
if case[0]!='l': I=I+R.ideal([s])
if case[1]!='l': I=I+R.ideal([r])
G=I.groebner_basis("singular:slimgb")
print(case,"dim",I.dimension(),"GB",list(G)[:20] if len(G)<20 else len(G))
