# Czy istnieje l=(a x+b y) z f st.2: f(l(p_i))+l''(p_i)=m(q_i), m!=0 ? Warunek: rank(M(a,b))<=5
P=[(3,0),(0,3),(-3,-3),(1,0),(-1,-1),(0,1)]
Q=[(0,3),(-3,-3),(3,0),(-1,-1),(0,1),(1,0)]
R.<a,b>=QQ[]
def test(P,Q,name):
    M=matrix(R,[[1,a*p[0]+b*p[1],(a*p[0]+b*p[1])^2,p[0],p[1],1,-q[0],-q[1]][:0]+[ (a*p[0]+b*p[1])^2,p[0],p[1],1,-q[0],-q[1]] for p,q in zip(P,Q)])
    # kolumny 1 i t pochlaniane przez l'' (t=l jest liniowe, 1 stała) -> M 6x6, warunek det=0
    d=M.det(); print(name,"det =",factor(d))
test(P,Q,"A (f st.2 od l(p))")
test(Q,P,"B (g st.2 od m(q))")
