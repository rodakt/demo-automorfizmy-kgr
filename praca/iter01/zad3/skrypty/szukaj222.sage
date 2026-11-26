# Słowa A2∘T3∘T2∘T1∘A1, T1: y+=a x^2+b x, T2: x+=c y^2+d y, T3: y+=e x^2+g x, A2 afiniczne (6 niewiadomych)
# A1 losowe małe wymierne; szukamy rozwiązań wymiernych (punkty wymierne ideału 0-wym.).
import random, json, sys, time
P=[(3,0),(0,3),(-3,-3),(1,0),(-1,-1),(0,1)]
Qp=[(0,3),(-3,-3),(3,0),(-1,-1),(0,1),(1,0)]
R=PolynomialRing(QQ,'a,b,c,d,e,g,m11,m12,m21,m22,t1,t2',order='degrevlex')
a,b,c,d,e,g,m11,m12,m21,m22,t1,t2=R.gens()
random.seed(int(sys.argv[1]) if len(sys.argv)>1 else 1)
out=open('tmp/postep.txt','a')
t0=time.time()
for it in range(10000):
    if time.time()-t0>float(sys.argv[2] if len(sys.argv)>2 else 200): break
    while True:
        A=matrix(QQ,2,2,[random.randint(-3,3) for _ in range(4)])
        if A.det()!=0: break
    tt=vector(QQ,[random.randint(-2,2),random.randint(-2,2)])
    eqs=[]
    for p,q in zip(P,Qp):
        x,y=A*vector(QQ,p)+tt
        y=y+a*x^2+b*x
        x=x+c*y^2+d*y
        y=y+e*x^2+g*x
        eqs+= [m11*x+m12*y+t1-q[0], m21*x+m22*y+t2-q[1]]
    I=R.ideal(eqs)
    try:
        if I.dimension()<0: continue
        if I.dimension()>0:
            out.write("dim>0 dla A=%s t=%s\n"%(list(A),list(tt))); out.flush()
            continue
        V=I.variety(QQ)
    except Exception as ex:
        continue
    for s in V:
        if s[m11]*s[m22]-s[m12]*s[m21]==0: continue
        if s[a]==0 or s[c]==0 or s[e]==0: tag='zdegenerowane'
        else: tag='OK'
        out.write("%s A=%s t=%s sol=%s\n"%(tag,list(A),list(tt),{str(k):str(v) for k,v in s.items()})); out.flush()
        if tag=='OK':
            sol={"autor":"iter01/zad3","opis":"slowo (2,2,2): A2 T3 T2 T1 A1, A1 losowe","postac":"slowo","czynniki":[
             {"typ":"afiniczne","A":[[str(A[0,0]),str(A[0,1])],[str(A[1,0]),str(A[1,1])]],"t":[str(tt[0]),str(tt[1])]},
             {"typ":"trojkatne","zmienia":"y","f":"(%s)*x**2+(%s)*x"%(s[a],s[b])},
             {"typ":"trojkatne","zmienia":"x","f":"(%s)*y**2+(%s)*y"%(s[c],s[d])},
             {"typ":"trojkatne","zmienia":"y","f":"(%s)*x**2+(%s)*x"%(s[e],s[g])},
             {"typ":"afiniczne","A":[[str(s[m11]),str(s[m12])],[str(s[m21]),str(s[m22])]],"t":[str(s[t1]),str(s[t2])]}]}
            json.dump(sol,open('rozwiazanie_222_%d.json'%int(time.time()*1000%1e9),'w'),indent=1)
print("koniec",it)
