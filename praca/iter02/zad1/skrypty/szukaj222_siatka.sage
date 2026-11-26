# Wariant szybki: s,e z siatki; D1(f)=0 jednowymiarowe -> pierwiastki wymierne f; potem dokladne (A),(B).
import sys
P=[(3,0),(0,3),(-3,-3),(1,0),(-1,-1),(0,1)]; Q=[(0,3),(-3,-3),(3,0),(-1,-1),(0,1),(1,0)]
R.<f>=QQ[]
out=open('tmp/siatka.txt','w'); n=0
vals=sorted(set(QQ(a)/b for a in range(-6,7) for b in range(1,5)))
for s in vals+['inf']:
  U=[y for (x,y) in P] if s=='inf' else [x+s*y for (x,y) in P]
  for e in vals:
    V=[e*x+f*y+U[i]^2 for i,(x,y) in enumerate(P)]
    D1=matrix(R,[[1,V[i],V[i]^2,Q[i][0],Q[i][1],U[i]] for i in range(6)]).det()
    if D1==0: continue
    for (f0,_) in D1.roots(QQ):
      n+=1
      v=[Vi(f0) for Vi in V]
      A=matrix(QQ,[[1,v[i],v[i]^2,-Q[i][0],-Q[i][1]] for i in range(6)]); b=vector(QQ,[-U[i] for i in range(6)])
      try: g0,g1,g2,c,d=A.solve_right(b)
      except: continue
      if g2==0: continue
      N=[c*Q[i][0]+d*Q[i][1] for i in range(6)]
      B=matrix(QQ,[[1,N[i],N[i]^2,-Q[i][0],-Q[i][1]] for i in range(6)])
      try: h0,h1,h2,m1,m2=B.solve_right(vector(QQ,[-v[i] for i in range(6)]))
      except: continue
      if h2==0 or c*m2-d*m1==0: continue
      print("KANDYDAT",s,e,f0,(g0,g1,g2,c,d),(h0,h1,h2,m1,m2)); sys.stdout.flush()
  out.write(f"s={s} gotowe, przypadkow z wymiernym f: {n}\n"); out.flush()
