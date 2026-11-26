load('skrypty/szukaj_lib.sage')
import sys
l=(0,1); m=(2,-1); df=3; dg=3
random.seed(int(1))
A=solveA(l,m,df,P,Q); B=solveA(m,l,dg,Q,P)
f=[A[k] for k in range(df+1)]; u=(A[df+1],A[df+2],A[df+3])
g=[-B[k] for k in range(dg+1)]; n=(B[dg+1],B[dg+2],B[dg+3])
# beta(x,y)=(l, l'') ; alpha = inverse of (x,y)->(n(x,y), m(x,y))
N=matrix(QQ,[[n[0],n[1]],[m[0],m[1]]]); c=vector(QQ,[n[2],0])
Ai=N.inverse(); ti=-Ai*c
S=lambda c: str(c)
fx=" + ".join("(%s)*x**%d"%(c,k) for k,c in enumerate(f))
gy=" + ".join("(%s)*y**%d"%(c,k) for k,c in enumerate(g))
sol={"autor":"iter01/zad2","opis":"alpha o t1 o t2 o beta, beta=(%s x+%s y, l''), t2: y+=f(x) st.3, t1: x+=g(y) st.3; l=%s, m=%s"%(l[0],l[1],l,m),
 "postac":"slowo","czynniki":[
 {"typ":"afiniczne","A":[[S(l[0]),S(l[1])],[S(u[0]),S(u[1])]],"t":["0",S(u[2])]},
 {"typ":"trojkatne","zmienia":"y","f":fx},
 {"typ":"trojkatne","zmienia":"x","f":gy},
 {"typ":"afiniczne","A":[[S(Ai[0,0]),S(Ai[0,1])],[S(Ai[1,0]),S(Ai[1,1])]],"t":[S(ti[0]),S(ti[1])]}]}
json.dump(sol,open(sys.argv[1],'w'),indent=1,ensure_ascii=False)
