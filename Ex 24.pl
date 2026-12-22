% Expected value / utility helper: expected_value(+Outcomes, -EV)
% Outcomes format: [prob_outcome(Prob, Value), ...]
expected_value(Outcomes, EV) :-
    expected_value_acc(Outcomes, 0, EV).

expected_value_acc([], Acc, Acc).
expected_value_acc([prob_outcome(P, V) | Rest], Acc, EV) :-
    NewAcc is Acc + (P * V),
    expected_value_acc(Rest, NewAcc, EV).

% Example (replace probabilities and values to match Ex 24)
sample_ev(EV) :-
    expected_value([
        prob_outcome(0.6, 100),
        prob_outcome(0.4, -20)
    ], EV).