:- module(workshop_units,
          [ workshop_unit/2,       % ?Unit, ?Quantity
            convert/4,             % +Value, +From, ?To, -Result
            inch_fraction/4        % +Millimetres, +Denominator, -Inches, -ErrorMm
          ]).
:- use_module(library(error)).

/** <module> Workshop unit converter

Factors follow from the exact definitions of the inch (25.4 mm), the
pound (0.45359237 kg) and standard gravity (9.80665 m/s2).
*/

%!  workshop_unit(?Unit, ?Quantity) is nondet.
%
%   Unit measures Quantity, one of `torque`, `pressure`, `flow`, `power`,
%   `mass` or `length`.

workshop_unit(Unit, Quantity) :-
    unit(Unit, Quantity, _).

%   unit(Unit, Quantity, Factor): Factor turns the unit into the base
%   unit of the quantity: Nm, Pa, l/min, W, kg and m.

unit(nm,        torque,   1).
unit(kgf_m,     torque,   9.80665).
unit(kgf_cm,    torque,   0.0980665).
unit(lbf_ft,    torque,   0.45359237*9.80665*0.3048).
unit(lbf_in,    torque,   0.45359237*9.80665*0.0254).
unit(pa,        pressure, 1).
unit(kpa,       pressure, 1000).
unit(mpa,       pressure, 1000000).
unit(bar,       pressure, 100000).
unit(psi,       pressure, 0.45359237*9.80665/(0.0254*0.0254)).
unit(atm,       pressure, 101325).
unit(at,        pressure, 98066.5).
unit(l_min,     flow,     1).
unit(l_s,       flow,     60).
unit(m3_h,      flow,     1000/60.0).
unit(cfm,       flow,     28.316846592).
unit(w,         power,    1).
unit(kw,        power,    1000).
unit(ps,        power,    735.49875).
unit(hp,        power,    550*0.45359237*9.80665*0.3048).
unit(kg,        mass,     1).
unit(g,         mass,     0.001).
unit(t,         mass,     1000).
unit(lb,        mass,     0.45359237).
unit(oz,        mass,     0.45359237/16).
unit(short_ton, mass,     907.18474).
unit(mm,        length,   0.001).
unit(cm,        length,   0.01).
unit(m,         length,   1).
unit(in,        length,   0.0254).
unit(ft,        length,   0.3048).

%!  convert(+Value, +From, +To, -Result) is det.
%!  convert(+Value, +From, -To, -Result) is multi.
%
%   Convert Value between two units of the same quantity. When To is
%   unbound, all other units of that quantity are tried on backtracking.

convert(Value, From, To, Result) :-
    must_be(number, Value),
    known(From, Quantity, F),
    (   var(To)
    ->  unit(To, Quantity, T),
        To \== From
    ;   known(To, ToQuantity, T),
        (   ToQuantity == Quantity
        ->  true
        ;   domain_error(unit_of(Quantity), To)
        )
    ),
    Result is float(Value*(F)/(T)).

known(Unit, Quantity, Factor) :-
    must_be(atom, Unit),
    (   unit(Unit, Quantity, Factor0)
    ->  Factor = Factor0
    ;   existence_error(unit, Unit)
    ).

%!  inch_fraction(+Millimetres, +Denominator, -Inches, -ErrorMm) is det.
%
%   Inches is the rational number closest to the length among fractions
%   with the given denominator, and ErrorMm is how much longer
%   (positive) or shorter (negative) it is than the length.

inch_fraction(Mm, Denominator, Inches, Error) :-
    must_be(number, Mm),
    must_be(between(1, 1024), Denominator),
    (   Mm >= 0
    ->  true
    ;   domain_error(length, Mm)
    ),
    N is floor(Mm/25.4*Denominator+0.5),
    Inches is N rdiv Denominator,
    Error is N*25.4/Denominator-Mm.
