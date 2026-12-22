gap> START_TEST("mpfi.tst");

# IncreaseInterval adds delta to both ends, BlowupInterval scales the radius
gap> x := NewFloat(IsMPFIFloat, 1, 5);;
gap> y := IncreaseInterval(x, 0.5_r);;
gap> [Inf(y), Sup(y)] = [0.5_r, 5.5_r];
true
gap> y := IncreaseInterval(x, 0.5_i);;
gap> [Inf(y), Sup(y)] = [0.5_r, 5.5_r];
true
gap> y := BlowupInterval(x, 0.5_r);;
gap> [Inf(y), Sup(y)] = [0.0_r, 6.0_r];
true
gap> y := BlowupInterval(x, 0.5_i);;
gap> [Inf(y), Sup(y)] = [0.0_r, 6.0_r];
true

#
gap> STOP_TEST("mpfi.tst");
