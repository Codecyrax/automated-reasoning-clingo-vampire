tff(input, type, a: $int).
tff(input, type, b: $int).
tff(input, type, c: $int).
tff(input, type, d: $int).
tff(input, type, e: $int).

tff(input, type, f: $int).
tff(input, type, g: $int).

tff(m1, type, m1: $int).
tff(m2, type, m2: $int).
tff(m3, type, m3: $int).

tff(a1, type, a1: $int).
tff(a2, type, a2: $int).

tff(a_value, axiom, a = 3).
tff(b_value, axiom, b = 2).
tff(c_value, axiom, c = 2).
tff(d_value, axiom, d = 3).
tff(e_value, axiom, e = 3).

tff(f, axiom, f = 10).
tff(g, axiom, g = 12).

tff(compute_m1, axiom, m1 = $product(a, c)).
tff(compute_m2, axiom, m2 = $product(b, d)).
tff(compute_m3, axiom, m3 = $product(c, e)).

tff(compute_a1, axiom, a1 = $sum(m1, m2)).
tff(compute_a2, axiom, a2 = $sum(m2, m3)).


