# Stopien 6, multistopien (3,2)/(2,3): a(t3(beta(p_i))) = t2(gamma(q_i)), t3=(x,y+x^3), t2=(x,y+x^2).
# Strona szescienna: l = x+s*y+c0 lub y+c0, m = k*y lub k*x (translacja x nie komutuje z t3 -> c0 zostaje).
# Kolejnosc (2,3) to (3,2) dla F^{-1}, tj. zamiana p<->q.
import json, itertools
Z=json.load(open('../../../../zadanie.json'))
P=[(QQ(p[0]),QQ(p[1])) for p in Z['punkty_p']]; Qp=[(QQ(q[0]),QQ(q[1])) for q in Z['punkty_q']]
R=PolynomialRing(QQ,'s,k,c0,s2,k2,A11,A12,A21,A22,T1,T2,w')
s,k,c0,s2,k2,A11,A12,A21,A22,T1,T2,w=R.gens()
def lm(case,ss,kk,x,y,cc=0):
    return (x+ss*y+cc, kk*y) if case==0 else (y+cc, kk*x)
for nazwa,(PP,QQp) in [("(3,2): szescienne przy p",(P,Qp)),("(2,3): szescienne przy q",(Qp,P))]:
  for c1,c2 in itertools.product([0,1],[0,1]):
    eqs=[]
    for p,q in zip(PP,QQp):
        l,m=lm(c1,s,k,*p,cc=c0); U=(l,m+l^3)
        l2,m2=lm(c2,s2,k2,*q); V=(l2,m2+l2^2)
        eqs+= [A11*U[0]+A12*U[1]+T1-V[0], A21*U[0]+A22*U[1]+T2-V[1]]
    eqs.append(w*k*k2*(A11*A22-A12*A21)-1)
    I=R.ideal(eqs)
    G=I.groebner_basis()
    print(nazwa,"przypadek",c1,c2,"baza[:4]:",list(G)[:4],"dim",I.dimension(),flush=True)
    if G!=[1]:
        print("  skladowe:",I.minimal_associated_primes(),flush=True)
