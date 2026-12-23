
direction(north).
direction(south).
direction(east).
direction(west).

cell(X, Y) :- dim(D), between(1, D, X), between(1, D, Y).

adjacent(X1, Y, X2, Y) :- cell(X1, Y), cell(X2, Y), X1 != X2.
adjacent(X, Y1, X, Y2) :- cell(X, Y1), cell(X, Y2), Y1 != Y2.

breeze(X, Y) :- cell(X, Y), adjacent(X1, Y1, X, Y), pit(X1, Y1).
stench(X, Y) :- cell(X, Y), adjacent(X1, Y1, X, Y), wumpus(X1, Y1).
glitter(X, Y) :- gold(X, Y), visited(X, Y).
visited(X, Y) :- percept(visited, X, Y).

percept(visited, 1, 1).
percept(visited, 1, 2).
percept(visited, 2, 1).
percept(visited, 2, 2).
percept(visited, 3, 1).
percept(visited, 3, 2).
percept(visited, 3, 3).
percept(visited, 4, 1).
percept(visited, 4, 2).
percept(visited, 4, 3).
percept(visited, 4, 4).
percept(breeze, 1, 2).
percept(breeze, 2, 3).
percept(stench, 3, 2).
