data([10, 20, 30, 40, 50]).

mean(List, Mean) :-
    sum_list(List, Sum),
    length(List, Len),
    Mean is Sum / Len.

std_dev(List, Std) :-
    mean(List, Mean),
    length(List, Len),
    findall(DiffSq, (member(X, List), DiffSq is (X - Mean) ** 2), Squares),
    sum_list(Squares, SumSq),
    Std is sqrt(SumSq / Len).

min_max_scale(List, Scaled) :-
    min_list(List, Min),
    max_list(List, Max),
    Range is Max - Min,
    findall(R, (
        member(X, List),
        V is (X - Min) / Range,
        R is round(V * 100) / 100
    ), Scaled).

standardize(List, Standardized) :-
    mean(List, Mean),
    std_dev(List, Std),
    findall(R, (
        member(X, List),
        V is (X - Mean) / Std,
        R is round(V * 100) / 100
    ), Standardized).