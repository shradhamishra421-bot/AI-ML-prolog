% Facts: rel(Object, Relation, Value).
rel(dog, is_a, animal).
rel(dog, has, tail).
rel(dog, can, bark).

rel(cat, is_a, animal).
rel(cat, has, tail).
rel(cat, can, meow).

rel(animal, needs, food).
rel(animal, can, move).

% Transitive is_a hierarchy
is_a_trans(X, Y) :- rel(X, is_a, Y).
is_a_trans(X, Z) :- rel(X, is_a, Y), is_a_trans(Y, Z).

% Direct or inherited properties
property(Object, Relation, Value) :- rel(Object, Relation, Value).
property(Object, Relation, Value) :-
    is_a_trans(Object, Parent),
    rel(Parent, Relation, Value),
    Relation \= is_a.