import sys, time
# Przypadek ll klasy (2,2,2) - ten sam układ co praca/iter02/zad2/skrypty/k222.sage (case ll)
# argument: p (liczba pierwsza) albo 0 (=QQ); drugi argument: 'std' albo 'slim'
p=int(sys.argv[1]); alg=sys.argv[2] if len(sys.argv)>2 else 'std'
K = QQ if p==0 else GF(p)
P=[(3,0),(0,3),(-3,-3),(1,0),(-1,-1),(0,1)]
Q=[(0,3),(-3,-3),(3,0),(-1,-1),(0,1),(1,0)]
names='a,b,a1,g0,h0,m1,m2,m0,g1,h1,g2,h2,w,mu,s,r'   # zmienne liniowe najpierw
R=PolynomialRing(K,names,order='degrevlex')
a,b,a1,g0,h0,m1,m2,m0,g1,h1,g2,h2,w,mu,s,r=R.gens()
eqs=[]
for (px,py),(qx,qy) in zip(P,Q):
    u = px+s*py; nq = mu*(qx+r*qy)
    v = a*px+b*py + u^2 + a1*u
    eqs.append(u+g2*v^2+g1*v+g0-nq)
    eqs.append(v+h2*nq^2+h1*nq+h0-(m1*qx+m2*qy+m0))
eqs.append(w*mu*g2*h2*(b-s*a)*(m2-r*m1)-1)
I=R.ideal(eqs)
t=time.time()
G=I.groebner_basis('singular:slimgb' if alg=='slim' else '')
print("p",p,alg,"czas",time.time()-t,"len",len(G),"G=[1]" if G==[1] or list(G)==[R(1)] else list(G)[:10],flush=True)
if list(G)!=[R(1)]: print("dim",R.ideal(G).dimension(),flush=True)
