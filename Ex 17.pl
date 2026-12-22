eligible_voting(Age) :- Age >= 18.
eligible_driving(Age) :- Age >= 18.
eligible_employment(Age) :- Age >= 18.

eligibility(Age, voting, eligible) :- eligible_voting(Age), !.
eligibility(_, voting, not_eligible).

eligibility(Age, driving, eligible) :- eligible_driving(Age), !.
eligibility(_, driving, not_eligible).

eligibility(Age, employment, eligible) :- eligible_employment(Age), !.
eligibility(_, employment, not_eligible).