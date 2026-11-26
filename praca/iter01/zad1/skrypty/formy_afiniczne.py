# Sprawdza: formy afiniczne l(x,y)=a x+b y+c, l'(x,y)=a' x+b' y+c' z l(p_i)=l'(q_i) dla wszystkich i.
import json, sympy as sp
Z=json.load(open('../../../../zadanie.json'))
P=[tuple(map(sp.Rational,p)) for p in Z['punkty_p']]; Q=[tuple(map(sp.Rational,q)) for q in Z['punkty_q']]
a,b,c,a2,b2,c2=sp.symbols('a b c a2 b2 c2')
eqs=[a*p[0]+b*p[1]+c-(a2*q[0]+b2*q[1]+c2) for p,q in zip(P,Q)]
print(sp.linsolve(eqs,[a,b,c,a2,b2,c2]))
