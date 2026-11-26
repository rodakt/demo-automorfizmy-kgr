# F = alpha o T_y(f3) o T_x(g) o T_y(f1) o beta. beta=(l,l'), l=x+s*y, l'=e*x+f*y, f1=u^2 (normalizacja).
# (A): u_i+g(v_i)=n(q_i), n=c x+d y  -> det[1,v,v^2,qx,qy,u]=0 (D1)
# (B): v_i+f3(nq_i)=m(q_i) -> det[1,nq,nq^2,qx,qy,v]=0 (D2)
import sys, json
P=[(3,0),(0,3),(-3,-3),(1,0),(-1,-1),(0,1)]; Q=[(0,3),(-3,-3),(3,0),(-1,-1),(0,1),(1,0)]
R.<e,f>=QQ[]
out=open('tmp/postep.txt','w')
cnt=0
for s in [QQ(a)/b for a in range(-4,5) for b in range(1,4) if gcd(a,b)==1]+['inf']:
    if s=='inf': U=[y for (x,y) in P]
    else: U=[x+s*y for (x,y) in P]
    V=[e*x+f*y+U[i]^2 for i,(x,y) in enumerate(P)]
    M1=matrix(R,[[1,V[i],V[i]^2,Q[i][0],Q[i][1],U[i]] for i in range(6)])
    D1=M1.det()
    if D1==0: out.write(f"s={s}: D1==0\n"); out.flush(); continue
    # rozwiaz (A) dla n symbolicznie: uzyj Cramera w polu ulamkow
    K=R.fraction_field()
    A=matrix(K,[[1,V[i],V[i]^2,-Q[i][0],-Q[i][1]] for i in range(6)])
    b=vector(K,[-U[i] for i in range(6)])
    # rozwiazanie z pierwszych 5 rownan (przy D1=0 spojne)
    try: sol=A[:5].solve_right(b[:5])
    except Exception as ex: out.write(f"s={s}: err {ex}\n"); continue
    c,d=sol[3],sol[4]
    N=[c*Q[i][0]+d*Q[i][1] for i in range(6)]
    M2=matrix(K,[[1,N[i],N[i]^2,Q[i][0],Q[i][1],V[i]] for i in range(6)])
    D2=M2.det().numerator()
    I=R.ideal([D1,D2])
    try:
        I2=I.saturation(R.ideal(A[:5,:5].det().numerator()*A[:5].matrix_from_columns([0,1,2,3,4]).det().denominator()))[0]
    except Exception: I2=I
    dimI=I2.dimension()
    pts=[]
    if dimI==0:
        pts=I2.variety(QQ)
    out.write(f"s={s}: dim={dimI} pts={pts}\n"); out.flush()
    for p in pts:
        print("KANDYDAT",s,p); sys.stdout.flush()
