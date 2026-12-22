% Prior and conditional probabilities (replace values to match Ex 21)
prior(h, 0.01).
likelihood(e_given_h, 0.90).
likelihood(e_given_not_h, 0.05).

posterior(Posterior) :-
    prior(h, PH),
    likelihood(e_given_h, PE_H),
    likelihood(e_given_not_h, PE_NotH),
    PNotH is 1 - PH,
    Evidence is (PE_H * PH) + (PE_NotH * PNotH),
    Posterior is (PE_H * PH) / Evidence.