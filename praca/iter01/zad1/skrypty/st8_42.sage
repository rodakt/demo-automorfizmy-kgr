# Stopien 8, multistopien (4,2)/(2,4): t4=(x,y+x^4+b4*x^2) (translacja usuwa x^3), reszta jak st6.sage
# Stopien 8, multistopien (4,2)/(2,4): t4=(x,y+x^4+b4*x^2) (translacja usuwa x^3), reszta jak st6.sage
# Stopien 8, multistopien (4,2)/(2,4): t4=(x,y+x^4+b4*x^2) (translacja usuwa x^3), reszta jak st6.sage
import json, itertools
Z=json.load(open('../../../../zadanie.json'))
P=[(QQ(p[0]),QQ(p[1])) for p in Z['punkty_p']]; Qp=[(QQ(q[0]),QQ(q[1])) for q in Z['punkty_q']]
R=PolynomialRing(QQ,'b4,s,k,c0,s2,k2,A11,A12,A21,A22,T1,T2,w')
b4,s,k,c0,s2,k2,A11,A12,A21,A22,T1,T2,w=R.gens()
def lm(case,ss,kk,x,y,cc=0):
    return (x+ss*y+cc, kk*y) if case==0 else (y+cc, kk*x)
for nazwa,(PP,QQp) in [("(4,2): czwartego st. przy p",(P,Qp)),("(2,4): czwartego st. przy q",(Qp,P))]:
  for c1,c2 in itertools.product([0,1],[0,1]):
    eqs=[]
    for p,q in zip(PP,QQp):
        l,m=lm(c1,s,k,*p,cc=c0); U=(l,m+l^4+b4*l^2)
        l2,m2=lm(c2,s2,k2,*q); V=(l2,m2+l2^2)
        eqs+= [A11*U[0]+A12*U[1]+T1-V[0], A21*U[0]+A22*U[1]+T2-V[1]]
    eqs.append(w*k*k2*(A11*A22-A12*A21)-1)
    I=R.ideal(eqs)
    G=I.groebner_basis()
    print(nazwa,"przypadek",c1,c2,"baza[:4]:",list(G)[:4],"dim",I.dimension(),flush=True)
    if G!=[1]:
        print("  skladowe:",I.minimal_associated_primes(),flush=True)
