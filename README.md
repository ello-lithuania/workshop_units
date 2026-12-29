# workshop_units

Converts the units found on tools and in manuals: torque, pressure, air flow, power, mass and length, and turns millimetres into inch fractions. A pack for SWI-Prolog 9, without dependencies.

```
?- pack_install(workshop_units).
?- use_module(library(workshop_units)).
?- convert(100, nm, lbf_ft, X).
X = 73.75621492772655.
?- inch_fraction(10, 16, F, Error).
F = 3 rdiv 8 (printed as 3r8), Error = -0.4750000000000014.
```

Every exported predicate is documented in the source with PlDoc. Run the
tests with `swipl -p library=prolog -g run_tests -t halt test/test_workshop_units.pl`.

Made by [dirbtuvems.lt](https://dirbtuvems.lt/) with the help of AI (Claude) and covered by unit tests.

License: BSD-2-Clause, see [LICENSE](LICENSE).
