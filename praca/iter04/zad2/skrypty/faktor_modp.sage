import re
for p,f in [(32003,'tmp/elim_32003.txt'),(65521,'tmp/elim_65521.txt')]:
    R=PolynomialRing(GF(p),'r'); r=R.gen()
    s=[l for l in open(f) if l.startswith('ELIM')][0]
    P=R(sage_eval(s.split('[')[1].split(']')[0],locals={'r':r}))
    print(p, P.factor(), "pierwiastki:", P.roots())
