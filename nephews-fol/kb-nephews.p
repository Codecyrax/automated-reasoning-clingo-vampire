tff(age_type, type, age: $int).
tff(color_type, type, color: $int).
tff(design_type, type, design: $int).
tff(boy_type, type, boy: $int).

tff(wears_color, type, wears_color: boy * color > $o).
tff(wears_design, type, wears_design: boy * design > $o).
tff(younger, type, younger: age * age > $o).

tff(green, type, green: color).
tff(yellow, type, yellow: color).
tff(white, type, white: color).

tff(camel, type, camel: design).
tff(giraffe, type, giraffe: design).
tff(panda, type, panda: design).

tff(age_4, type, age_4: age).
tff(age_5, type, age_5: age).
tff(age_6, type, age_6: age).

tff(huey, type, huey: boy).
tff(dewey, type, dewey: boy).
tff(louie, type, louie: boy).

tff(younger_huey_green, axiom, younger(age_4, age_5)).
tff(five_year_old_camel, axiom, wears_design(huey, camel)).
tff(dewey_yellow, axiom, wears_color(dewey, yellow)).
tff(louie_giraffe, axiom, wears_design(louie, giraffe)).
tff(panda_not_white, axiom, ~(wears_design(louie, panda))).
