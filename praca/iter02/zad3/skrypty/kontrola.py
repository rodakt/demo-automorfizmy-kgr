# Niezależna kontrola (i) i wyznacznika z (iv), sympy, dokładnie nad Q
import json, sympy as sp
Z=json.load(open('../../../zadanie.json'))
P=[tuple(map(sp.Rational,p)) for p in Z['punkty_p']]; Q=[tuple(map(sp.Rational,q)) for q in Z['punkty_q']]
M=sp.Matrix([[p[0],p[1],1,-q[0],-q[1]] for p,q in zip(P,Q)])
print("(i) rzad [x,y,1,-qx,-qy] =",M.rank(), " jadro:",M.nullspace())
a,b=sp.symbols('a b')
for nazwa,(X,Y) in {"A (f na p)":(P,Q),"B (g na q)":(Q,P)}.items():
    D=sp.Matrix([[(a*x[0]+b*x[1])**2,x[0],x[1],1,-y[0],-y[1]] for x,y in zip(X,Y)]).det()
    print(nazwa,"det =",sp.factor(D))
