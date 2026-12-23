
type(a, int).
type(b, int).
type(c, int).
type(d, int).
type(e, int).
type(f, int).
type(g, int).

a(3).
b(2).
c(2).
d(3).
e(3).
f(10).
g(12).

m1(X) :- a(Y), c(Z), X = Y * Z.
m2(X) :- b(Y), d(Z), X = Y * Z.
m3(X) :- c(Y), e(Z), X = Y * Z.

a1(X) :- m1(Y), m2(Z), X = Y + Z.
a2(X) :- m2(Y), m3(Z), X = Y + Z.

:- f(X), a1(Y), X != Y.
:- g(X), a2(Y), X != Y.
