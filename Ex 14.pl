% course(CourseName, InterestsList, SkillsList).
course("Artificial Intelligence", [ai, "problem solving"], [python, logic]).
course("Machine Learning", [ai, data], [python, mathematics]).
course("Cyber Security", [security, networking], [networking, programming]).
course("Web Development", [web, design], [html, javascript, programming]).
course("Data Science", [data, statistics], [python, mathematics, statistics]).

normalize_list(Items, Normalized) :-
    findall(Lower, (
        member(Item, Items),
        string_lower(Item, LowerStr),
        string_codes(LowerStr, Codes),
        exclude(is_space, Codes, CleanCodes),
        atom_codes(Lower, CleanCodes)
    ), Raw),
    sort(Raw, Normalized).

is_space(32).

intersection_count(ListA, ListB, Count) :-
    ord_intersection(ListA, ListB, Common),
    length(Common, Count).

recommend_course(StudentInterests, StudentSkills, Course, Score-InterestMatch-SkillMatch) :-
    course(Course, ReqInterests, ReqSkills),
    normalize_list(StudentInterests, NormStudentInt),
    normalize_list(StudentSkills, NormStudentSkill),
    normalize_list(ReqInterests, NormReqInt),
    normalize_list(ReqSkills, NormReqSkill),
    intersection_count(NormStudentInt, NormReqInt, InterestMatch),
    intersection_count(NormStudentSkill, NormReqSkill, SkillMatch),
    Score is InterestMatch + SkillMatch,
    number(Score),
    Score > 0.

recommend_courses(StudentInterests, StudentSkills, Ranked) :-
    findall(Score-InterestMatch-SkillMatch-Course,
        recommend_course(StudentInterests, StudentSkills, Course, Score-InterestMatch-SkillMatch),
        Pairs),
    sort(Pairs, SortedAsc),
    reverse(SortedAsc, Ranked).