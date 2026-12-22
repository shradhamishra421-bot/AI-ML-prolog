% diagnose(+SymptomsList, -Problem, -Solution)
% SymptomsList: [battery(yes/no), fuel(yes/no), engine(yes/no), sound(yes/no), start(yes/no)]

diagnose(Symptoms, 'Battery is weak or dead.', 'Charge or replace the battery.') :-
    member(battery(no), Symptoms), !.

diagnose(Symptoms, 'Fuel is empty.', 'Refill the fuel tank.') :-
    member(fuel(no), Symptoms), !.

diagnose(Symptoms, 'Engine overheating.', 'Check coolant and radiator.') :-
    member(engine(yes), Symptoms), !.

diagnose(Symptoms, 'Unusual engine noise.', 'Check engine components.') :-
    member(sound(yes), Symptoms), !.

diagnose(Symptoms, 'Starter motor problem.', 'Check the starter motor.') :-
    member(start(no), Symptoms), !.

diagnose(_, 'No major car fault detected.', 'No action required.').