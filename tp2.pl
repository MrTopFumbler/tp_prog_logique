disque(a, [-1, 0, 0, 0, 0, 0]).
disque(b, [-1, -1, 0, 0, 0, 0]).
disque(c, [-1, 0, -1, 0, 0, 0]).
disque(d, [-1, 0, 0, -1, 0, 0]).
disque(e, [-1, -1, -1, 0, 0, 0]).
disque(f, [-1, -1, 0, -1, 0, 0]).
disque(g, [-1, 0, -1, 0, -1, 0]).
disque(h, [-1, -1, -1, -1, 0, 0]).
disque(i, [-1, -1, -1, 0, -1, 0]).
disque(j, [-1, -1, 0, -1, -1, 0]).
disque(k, [-1, -1, -1, -1, -1, 0]).
disque(l, [-1, -1, -1, -1, -1, -1]).

liste_des_disques(L) :-
    findall(Disque, disque(Disque, _), L).


rotation_droite(M, [H|T]) :-
    append(T, [H], M).


    
orienter(M1, M2, N) :-
    orienter(M1, M2, N, M1).


orienter(M1, M1, 0, _).
orienter(M1, M2, N, Mem) :-
    rotation_droite(M1, R),
    R \= Mem,
    orienter(R, M2, N1, Mem),
    N is N1 + 1.

% Jsp si faut faire ça ou si c'est de la triche :(
empilement_secteur(0, 0, 0).
empilement_secteur(2, -1, 1).
empilement_secteur(0, -1, 2).
empilement_secteur(1, -1, 0).

empilement([], [], []).
empilement([H1|T1], [H|T], [H2|T2]) :-
    empilement_secteur(H1, H, H2),
    empilement(T1, T, T2).




etat_initial([[0,0,0,0,0,0], L]) :-
    liste_des_disques(L).

etat_final([[0,0,0,0,0,0], []]).

% Si la surface est plane (on ne compte pas les différentes rotations)
arc([[0,0,0,0,0,0], L1], [S2, L2], [D, 0]) :-
    member(D, L1),
    disque(D, M),
    subtract(L1, [D], L2),
    empilement([0,0,0,0,0,0], M, S2).

% Si la surface n'est pas plane
arc([S1, L1], [S2, L2], [D, N]) :-
    S1 \= [0,0,0,0,0,0],
    member(D, L1),
    disque(D, M),
    subtract(L1, [D], L2),
    orienter(M, MR, N),
    empilement(S1, MR, S2).


solution(S) :-
    etat_initial(E), etat_final(F),
    parcours(E, F, [], CheminInverse),
    reverse(CheminInverse, S).


parcours(F, F, Acc, Acc).


parcours(D, F, Acc, Chemin) :-
    arc(D, E, Action),
    parcours(E, F, [Action|Acc], Chemin).

% Compte le nb de solutions existantes
nb_solutions(N) :-
    findall(1, solution(_), L), length(L,N).
    % Pour chaque solution, on met un 1 dans une liste puis on cherche sa longueur