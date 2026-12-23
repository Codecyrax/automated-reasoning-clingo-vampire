
tff(pit, axiom, (
    ! [X: $int, Y: $int] : (
        Pit(X, Y) <=> (
            Breeze(X - 1, Y) | Breeze(X + 1, Y) | Breeze(X, Y - 1) | Breeze(X, Y + 1)
        )
    )
)).

tff(wumpus, axiom, (
    ! [X: $int, Y: $int] : (
        Wumpus(X, Y) <=> (
            Stench(X - 1, Y) | Stench(X + 1, Y) | Stench(X, Y - 1) | Stench(X, Y + 1)
        )
    )
)).

tff(glitter, axiom, (
    ! [X: $int, Y: $int] : (
        Glitter(X, Y) => Visited(X, Y)
    )
)).

tff(safe, axiom, (
    ! [X: $int, Y: $int] : (
        Visited(X, Y) => ~(Pit(X, Y) | Wumpus(X, Y))
    )
)).
