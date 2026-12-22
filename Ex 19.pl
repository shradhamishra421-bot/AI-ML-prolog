% Bayes' Theorem: P(Sick | Positive)
bayes_posterior(Prior, CondSick, CondHealthy, Evidence, Posterior) :-
    Evidence is (CondSick * Prior) + (CondHealthy * (1 - Prior)),
    Posterior is (CondSick * Prior) / Evidence.

bayes_example(Prior, CondSick, CondHealthy, Evidence, Posterior) :-
    Total = 1000,
    Sick = 100,
    Healthy = 900,
    PosSick = 90,
    PosHealthy = 45,
    Prior is Sick / Total,
    CondSick is PosSick / Sick,
    CondHealthy is PosHealthy / Healthy,
    bayes_posterior(Prior, CondSick, CondHealthy, Evidence, Posterior).

% Ex 20: Alarm BBN joint probability
alarm_joint(Result) :-
    Call1 = 0.90,
    Call2 = 0.70,
    Alarm = 0.001,
    NoBurglary = 0.999,
    NoEarthquake = 0.998,
    Result is Call1 * Call2 * Alarm * NoBurglary * NoEarthquake.

alarm_percentage(Percent) :-
    alarm_joint(Result),
    Percent is Result * 100.