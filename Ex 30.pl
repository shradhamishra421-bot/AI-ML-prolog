point(1, 2, a).
point(2, 3, a).
point(3, 4, a).
point(8, 8, b).
point(9, 9, b).
point(10, 10, b).

knn_predict(A, B, K, Predicted) :-
    findall(Dist2-Class, (
        point(X, Y, Class),
        Dist2 is (X - A) ** 2 + (Y - B) ** 2
    ), Pairs),
    keysort(Pairs, Sorted),
    take(K, Sorted, NearestPairs),
    findall(Class, member(_-Class, NearestPairs), NearestClasses),
    majority_class(NearestClasses, Predicted).

take(0, _, []) :- !.
take(_, [], []) :- !.
take(N, [H|T], [H|R]) :-
    N > 0,
    N1 is N - 1,
    take(N1, T, R).

majority_class(Classes, Winner) :-
    findall(Count-C, (
        sort(Classes, Unique),
        member(C, Unique),
        count_occ(Classes, C, Count)
    ), Counts),
    keysort(Counts, SortedCounts),
    last(SortedCounts, _-Winner).

count_occ([], _, 0).
count_occ([X|T], X, N) :- !, count_occ(T, X, N1), N is N1 + 1.
count_occ([_|T], X, N) :- count_occ(T, X, N).