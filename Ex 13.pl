block(a).
block(b).
block(c).

on(a, b).
on(b, c).
on_table(c).

clear(X) :-
    block(X),
    \+ on(_, X).

supports_cycle(Start) :-
    dfs_cycle(Start, [Start]).

dfs_cycle(Current, Visited) :-
    on(Current, Next),
    member(Next, Visited), !.
dfs_cycle(Current, Visited) :-
    on(Current, Next),
    \+ member(Next, Visited),
    dfs_cycle(Next, [Next|Visited]).

valid_state :-
    forall(block(X), (on(X, _); on_table(X))),
    forall((on(X, Y), on(X, Z)), Y == Z),
    \+ (block(B), supports_cycle(B)).