# Wersja z eliminacją A2: obrazy r_i = T3T2T1A1(p_i) muszą spełniać te same zależności afiniczne co q_i
# (3 zależności x 2 współrzędne = 6 równań w a,b,c,d,e,g). A2 odzyskiwane potem liniowo.
import random, json, sys, time
P=[(3,0),(0,3),(-3,-3),(1,0),(-1,-1),(0,1)]
Qp=[(0,3),(-3,-3),(3,0),(-1,-1),(0,1),(1,0)]
Mq=matrix(QQ,[[q[0] for q in Qp],[q[1] for q in Qp],[1]*6])
K=Mq.right_kernel().basis()
R=PolynomialRing(QQ,'a,b,c,d,e,g')
a,b,c,d,e,g=R.gens()
random.seed(int(sys.argv[1])); out=open('tmp/postepb.txt','a'); t0=time.time()
it=0
while time.time()-t0<float(sys.argv[2]):
    it+=1
    while True:
        A=matrix(QQ,2,2,[random.randint(-3,3) for _ in range(4)])
        if A.det()!=0: break
    tt=vector(QQ,[random.randint(-2,2),random.randint(-2,2)])
    rs=[]
    for p in P:
        x,y=A*vector(QQ,p)+tt
        y=y+a*x^2+b*x; x=x+c*y^2+d*y; y=y+e*x^2+g*x
        rs.append((x,y))
    eqs=[sum(k[i]*rs[i][j] for i in range(6)) for k in K for j in range(2)]
    I=R.ideal(eqs)
    try:
        dim=I.dimension()
        if dim<0: continue
        if dim>0: out.write("dim%d A=%s t=%s\n"%(dim,list(A),list(tt))); out.flush(); continue
        V=I.variety(QQ)
    except Exception: continue
    for s in V:
        if s[a]*s[c]*s[e]==0: continue
        R2=[(QQ(r[0].subs(s)),QQ(r[1].subs(s))) for r in rs]
        Mr=matrix(QQ,[[r[0] for r in R2],[r[1] for r in R2],[1]*6])
        if Mr.rank()<3: continue
        X=Mr.transpose().solve_right(Mq[:2].transpose())  # 3x2
        M=X[:2].transpose(); t=X[2]
        if M.det()==0: continue
        sol={"autor":"iter01/zad3","opis":"slowo (2,2,2): A2 T3 T2 T1 A1, A1 losowe, Groebner","postac":"slowo","czynniki":[
         {"typ":"afiniczne","A":[[str(A[0,0]),str(A[0,1])],[str(A[1,0]),str(A[1,1])]],"t":[str(tt[0]),str(tt[1])]},
         {"typ":"trojkatne","zmienia":"y","f":"(%s)*x**2+(%s)*x"%(s[a],s[b])},
         {"typ":"trojkatne","zmienia":"x","f":"(%s)*y**2+(%s)*y"%(s[c],s[d])},
         {"typ":"trojkatne","zmienia":"y","f":"(%s)*x**2+(%s)*x"%(s[e],s[g])},
         {"typ":"afiniczne","A":[[str(M[0,0]),str(M[0,1])],[str(M[1,0]),str(M[1,1])]],"t":[str(t[0]),str(t[1])]}]}
        fn='rozwiazanie_222_s%s_%d.json'%(sys.argv[1],it)
        json.dump(sol,open(fn,'w'),indent=1); out.write("ZNALEZIONO %s\n"%fn); out.flush()
out.write("koniec seed %s it=%d\n"%(sys.argv[1],it)); out.flush()
