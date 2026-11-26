# Stopien 4 = multistopien (2,2): F = alpha o t1 o a o t2 o beta (patrz notatki.md, normalizacja).
# Warunek: punkty U_i=(l(p_i), m(p_i)+l(p_i)^2) i V_i=(l'(q_i), m'(q_i)+l'(q_i)^2) zwiazane afinicznym a.
import json, itertools
Z=json.load(open('../../../../zadanie.json'))
P=[(QQ(p[0]),QQ(p[1])) for p in Z['punkty_p']]; Qp=[(QQ(q[0]),QQ(q[1])) for q in Z['punkty_q']]
R=PolynomialRing(QQ,'s,k,s2,k2,A11,A12,A21,A22,T1,T2,w')
s,k,s2,k2,A11,A12,A21,A22,T1,T2,w=R.gens()
def lm(case,ss,kk,x,y):
    return (x+ss*y, kk*y) if case==0 else (y, kk*x)
for c1,c2 in itertools.product([0,1],[0,1]):
    eqs=[]
    for p,q in zip(P,Qp):
        l,m=lm(c1,s,k,*p); U=(l,m+l^2)
        l2,m2=lm(c2,s2,k2,*q); V=(l2,m2+l2^2)
        eqs+= [A11*U[0]+A12*U[1]+T1-V[0], A21*U[0]+A22*U[1]+T2-V[1]]
    eqs.append(w*k*k2*(A11*A22-A12*A21)-1)
    I=R.ideal(eqs)
    G=I.groebner_basis()
    print("przypadek",c1,c2,"baza:",list(G)[:5], "dim", I.dimension(), flush=True)
    if G!=[1]:
        print(" skladowe:", I.minimal_associated_primes(), flush=True)
