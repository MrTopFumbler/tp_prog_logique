	%***************
	% Les personnes
	%***************
	
personne(edouard,   homme,  72, retraite(commandant(armee_de_terre)), nice		).
personne(agathe,    femme,  58, musicienne(blues),                    nice		).
personne(gaston,    homme,  65, retraite(chauffeur(semvat)),          balma		).
personne(simone,    femme,  65, retraite(cableur(airbus)),            balma		).
personne(georges,   homme,  28, animateur(club_med),                  toulouse	).
personne(marie_cecile,femme,35, clerc_de_notaire,                     toulouse	).
personne(octave,    homme,  40, huissier,                             nice		).
personne(elton,     homme,  10, ecolier,                              toulouse	).
personne(vanessa,   femme,  5,  ecolier,                              toulouse	).

	%*************************
	% Les relations de parente
	%*************************
	
parent(edouard, marie_cecile).
parent(agathe,  marie_cecile).
parent(edouard, octave		).
parent(agathe,  octave		).
parent(gaston,  georges		).
parent(simone,  georges		).
parent(georges, elton		).
parent(georges, vanessa		).
parent(marie_cecile, elton	).
parent(marie_cecile, vanessa).

	%********
	% Regles
	%********
	
pere(Pere, Enfant) :-
   personne(Pere, homme, _Age, _Profession, _Ville),
   parent(Pere, Enfant).

fille(Fille, Parent) :-
   personne(Fille, femme, _Age, _Profession, _Ville),
   parent(Parent, Fille).
   
%-------------------------------
% Ajouter vos nouvelles regles a partir d'ici
%-------------------------------  
 
mere(Mere, Enfant) :-
	personne(Mere, femme, _Age, _Profession, _Ville),
	parent(Mere, Enfant).

fils(Fils, Parent) :-
	personne(Fils, homme, _Age, _Profession, _Ville),
	parent(Parent, Fils).

parent_ecolier(P) :-
	personne(P, _, _, _, _), once((parent(P, E), personne(E, _, _, ecolier, _))).