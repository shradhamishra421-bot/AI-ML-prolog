% Prior probabilities
burglary_prior(0.01).
earthquake_prior(0.02).

% Alarm probability given burglary and earthquake
alarm_prob(AlarmProb) :-
    burglary_prior(B),
    earthquake_prior(E),
    AlarmProb is 0.95 * B + 0.30 * E.

alarm_prob_rounded(Decimals, Rounded) :-
    alarm_prob(AlarmProb),
    Factor is 10 ** Decimals,
    Rounded is round(AlarmProb * Factor) / Factor.