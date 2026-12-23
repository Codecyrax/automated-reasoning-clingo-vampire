include ('kb-wumpus.lp')
query :- percept(breeze, 1, 1), not pit(1, 1).
query :- percept(breeze, 2, 2), pit(2, 2).
query :- percept(stench, 3, 1), not wumpus(3, 1).
query :- percept(stench, 4, 2), wumpus(4, 2).
query :- percept(glitter, 3, 3), gold(3, 3).
query :- not percept(glitter, 4, 4), not gold(4, 4).
query :- not percept(breeze, 1, 3), not pit(1, 3), not wumpus(1, 3).

:- not query.
