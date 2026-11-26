# Kontrola: brak niestałych form afinicznych l, l' z l(p_i)=l'(q_i); lista multistopni o iloczynie <= 8.
import json, sympy as sp
d=json.load(open('../../../zadanie.json'))
P=[[sp.Rational(c) for c in p] for p in d['punkty_p']]; Q=[[sp.Rational(c) for c in q] for q in d['punkty_q']]
M=sp.Matrix([[p[0],p[1],1,-q[0],-q[1]] for p,q in zip(P,Q)])
print("rzad [x,y,1,-qx,-qy] =",M.rank(),"(5 => jedyne rozwiazanie zerowe, l=l'=0)")
def md(n,mn=2):
    if n==1: return [()]
    return [(k,)+r for k in range(mn,n+1) if n%k==0 for r in md(n//k)]
for n in range(2,9): print(n, md(n))
