	% Description de graphes
	% ----------------------
	% Chaque clause donne le nom du graphes, la liste des sommets et la liste des arcs.
	% g1 est un graphe acyclique
	% g2 contient des cycles
	

graphe(g1, [1,2,3,4,5,6], [[1,2],[1,3],[2,4],[3,4],[4,5],[4,6]]).

graphe(g2, [1,2,3,4,5,6], [[1,2],[1,3],[2,3],[2,4],[3,4],[4,1],[4,5],[4,6]]).

arc(G, O, E) :-
	graphe(G, X, U), % Récupérer le graphe de nom G avec X les sommets et U les arcs
	member([O, E], U), % Vérifier qu'il existe un arc de O à E
	member(O, X), member(E, X). % Vérifier que les sommet O et E existent

existe_chemin(_G, E, E).

existe_chemin(G, O, E) :-
	arc(G, O, Suivant),
	existe_chemin(G, Suivant, E), !.


existe_chemin_sans_circuit(G, O, E) :-
    existe_chemin_sans_circuit(G, O, E, [O]), !.

existe_chemin_sans_circuit(_G, E, E, _Visites).

existe_chemin_sans_circuit(G, O, E, Visites) :-
    arc(G, O, Suivant),
    \+ member(Suivant, Visites), % Si suivant n'est PAS dans visites
    existe_chemin_sans_circuit(G, Suivant, E, [Suivant|Visites]).



chemin(G, O, E, Chemin) :-
    parcours(G, O, E, [], CheminInverse),
    reverse(CheminInverse, Chemin).


parcours(_, E, E, Acc, Acc).


parcours(G, O, E, Acc, Chemin) :-
    arc(G, O, Suivant),
    parcours(G, Suivant, E, [[O, Suivant]|Acc], Chemin).