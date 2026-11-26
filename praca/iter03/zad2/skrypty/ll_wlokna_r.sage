import sys, time
# Włókna po r: r ustalone (wymierne), s zmienną; GB nad QQ. Argument: lista r przez przecinki
P=[(3,0),(0,3),(-3,-3),(1,0),(-1,-1),(0,1)]
Q=[(0,3),(-3,-3),(3,0),(-1,-1),(0,1),(1,0)]
R=PolynomialRing(QQ,'a,b,a1,g0,h0,m1,m2,m0,g1,h1,g2,h2,w,mu,s',order='degrevlex')
a,b,a1,g0,h0,m1,m2,m0,g1,h1,g2,h2,w,mu,s=R.gens()
for r0 in sys.argv[1].split(','):
    r=QQ(r0); eqs=[]
    for (px,py),(qx,qy) in zip(P,Q):
        u = px+s*py; nq = mu*(qx+r*qy)
        v = a*px+b*py + u^2 + a1*u
        eqs.append(u+g2*v^2+g1*v+g0-nq)
        eqs.append(v+h2*nq^2+h1*nq+h0-(m1*qx+m2*qy+m0))
    eqs.append(w*mu*g2*h2*(b-s*a)*(m2-r*m1)-1)
    I=R.ideal(eqs); t=time.time()
    try:
        alarm(40); G=I.groebner_basis(); cancel_alarm()
        res = "[1]" if list(G)==[R(1)] else ("dim %d "%I.dimension()+str(I.elimination_ideal(R.gens()[:-1]).gens()))
    except AlarmInterrupt:
        res="timeout"
    print("r=",r,res,round(time.time()-t,1),flush=True)
