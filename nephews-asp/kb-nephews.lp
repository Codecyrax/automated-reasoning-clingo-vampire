
color(green).
color(yellow).
color(white).

design(camel).
design(giraffe).
design(panda).

age(4).
age(5).
age(6).

boy(huey).
boy(dewey).
boy(louie).

1 { wears_color(B, C) : color(C) } 1 :- boy(B).
1 { wears_design(B, D) : design(D) } 1 :- boy(B).

:- wears_color(B1, C), wears_color(B2, C), B1 != B2.
:- wears_design(B1, D), wears_design(B2, D), B1 != B2.

:- wears_color(huey, green), wears_color(B, green), age(huey, A1), age(B, A2), A1 >= A2.
:- wears_design(B, camel), age(B, A), A != 5.
:- wears_color(dewey, C), C != yellow.
:- wears_design(louie, D), D != giraffe.
:- wears_design(louie, panda).