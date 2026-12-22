gap> START_TEST("mpc.tst");

# ObjByExtRep inverts ExtRepOfObj, also when a part is zero
gap> RoundTrip := x -> NewFloat(IsMPCFloat, ExtRepOfObj(x));;
gap> ForAll([NewFloat(IsMPCFloat, 3, 1), 1.5_c, NewFloat(IsMPCFloat, 0, 2),
>            0.0_c], x -> RoundTrip(x) = x);
true

#
gap> STOP_TEST("mpc.tst");
