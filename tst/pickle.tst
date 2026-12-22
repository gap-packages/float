gap> START_TEST("pickle.tst");

# unpickling a pickled float returns an equal float of the same type
gap> RoundTrip := x -> IO_Unpickle(IO_Pickle(x));;
gap> x := NewFloat(IsIEEE754FloatRep, 3/2);;
gap> RoundTrip(x) = x;
true
gap> if IsBound(MPFR_INT) then
>   x := 1.5_r;
>   Assert(0, RoundTrip(x) = x and IsMPFRFloat(RoundTrip(x)));
> fi;
gap> if IsBound(MPFI_INT) then
>   x := NewFloat(IsMPFIFloat, 1, 3);
>   y := RoundTrip(x);
>   Assert(0, IsMPFIFloat(y) and Inf(y) = Inf(x) and Sup(y) = Sup(x));
> fi;
gap> if IsBound(MPC_INT) then
>   for x in [NewFloat(IsMPCFloat, 3, 1), 1.5_c, 0.0_c] do
>     Assert(0, RoundTrip(x) = x and IsMPCFloat(RoundTrip(x)));
>   od;
> fi;

#
gap> STOP_TEST("pickle.tst");
