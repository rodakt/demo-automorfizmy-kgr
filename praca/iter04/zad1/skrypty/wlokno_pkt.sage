load('skrypty/ll_minory_wlokno.sage')
I=R.ideal(mins); print("dim",I.dimension())
V=I.variety(QQbar)
for pt in V:
    print({str(k):v for k,v in pt.items()}, "wymierne:", all(v in QQ for v in pt.values()))
