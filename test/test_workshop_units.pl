:- encoding(utf8).
:- use_module(library(plunit)).
:- use_module(library(aggregate)).
:- use_module(library(workshop_units)).

:- begin_tests(workshop_units).
near(A, B) :- abs(A-B) < 1.0e-6.
test(torque, true(near(X, 73.756215))) :- convert(100, nm, lbf_ft, X).
test(pressure, true(near(X, 14.503774))) :- convert(1, bar, psi, X).
test(power, true(near(X, 1.341022))) :- convert(1, kw, hp, X).
test(flow, true(near(X, 16.666667))) :- convert(1, m3_h, l_min, X).
test(length, true(near(X, 25.4))) :- convert(1, in, mm, X).
test(back, true(near(X, 7))) :- forall(workshop_unit(U, Q), forall(workshop_unit(V, Q), (convert(7, U, V, A), convert(A, V, U, B), near(B, 7)))), X = 7.
test(all_pressures, N == 6) :- aggregate_all(count, convert(1, bar, _, _), N).
test(fraction, true((F =:= 3 rdiv 8, near(E, -0.475)))) :- inch_fraction(10, 16, F, E).
test(whole, F == 1) :- inch_fraction(25.4, 64, F, _).
test(mixed, error(domain_error(unit_of(torque), bar))) :- convert(1, nm, bar, _).
test(unknown, error(existence_error(unit, furlong))) :- convert(1, furlong, m, _).
:- end_tests(workshop_units).
