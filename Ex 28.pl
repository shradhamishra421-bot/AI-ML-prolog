% Replace with Ex 28 facts/rules
metric_example(Score, Status) :-
    Score >= 0.5,
    Status = pass.
metric_example(Score, Status) :-
    Score < 0.5,
    Status = fail.