import sys, time, itertools
# Włókna przypadku ll: ustalone s, r wymierne; GB nad QQ układu w pozostałych zmiennych.
P=[(3,0),(0,3),(-3,-3),(1,0),(-1,-1),(0,1)]
Q=[(0,3),(-3,-3),(3,0),(-1,-1),(0,1),(1,0)]
vals=[0,1,-1,2,-2,1/2,-1/2,3,-3,1/3,-1/3]
R=PolynomialRing(QQ,'a,b,a1,g0,h0,m1,m2,m0,g1,h1,g2,h2,w,mu',order='degrevlex')
a,b,a1,g0,h0,m1,m2,m0,g1,h1,g2,h2,w,mu=R.gens()
for s0,r0 in itertools.product(vals,vals):
    s=QQ(s0); r=QQ(r0)
    eqs=[]
    for (px,py),(qx,qy) in zip(P,Q):
        u = px+s*py; nq = mu*(qx+r*qy)
        v = a*px+b*py + u^2 + a1*u
        eqs.append(u+g2*v^2+g1*v+g0-nq)
        eqs.append(v+h2*nq^2+h1*nq+h0-(m1*qx+m2*qy+m0))
    eqs.append(w*mu*g2*h2*(b-s*a)*(m2-r*m1)-1)
    I=R.ideal(eqs); t=time.time()
    try:
        alarm(20); G=I.groebner_basis(); cancel_alarm()
        res = "[1]" if list(G)==[R(1)] else ("dim %d"%I.dimension())
        if list(G)!=[R(1)] and I.dimension()==0:
            res += " pkt_wym: "+str(I.variety(QQ))
    except AlarmInterrupt:
        res="timeout"
    print(s,r,res,round(time.time()-t,1),flush=True)
