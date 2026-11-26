load('skrypty/ll_minory_wlokno.sage')
f=G[0].univariate_polynomial(); print("wielomian w:",f.factor()); print("disc kwadrat w Q?", f.discriminant().is_square())
