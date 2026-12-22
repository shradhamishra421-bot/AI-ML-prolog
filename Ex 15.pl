% Knowledge Base (First-Order Logic -> Horn clauses)
human(socrates).
mortal(X) :- human(X).

% Resolution proof for goal: mortal(socrates)
% Negated goal: \+ mortal(socrates)
resolve_mortal(socrates, proved) :-
    human(socrates),
    mortal(socrates),
    !.
resolve_mortal(X, not_proved) :-
    \+ mortal(X).

% Helper predicate for explicit resolution trace
prove_by_resolution(Goal, Result) :-
    (   call(Goal) ->
        Result = 'Empty clause obtained. Theorem PROVED.'
    ;   Result = 'Could not derive the empty clause.'
    ).