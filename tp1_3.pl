	% Premiere definition de factorielle(N)
	% 2 clauses : cas trivial et clause recursive
	% factorielle(0) = 1 
	% factorielle(N) = N*factorielle(N-1)


% Version de base

fact(0,1) :- !.				

fact(N,F) :-				
	N1 is N-1,
	fact(N1,F1),
	F is N*F1.



% Version sans coupe-choix

fact2(0,1).			

fact2(N,F) :-
	N > 0,			
	N1 is N-1,
	fact2(N1,F1),
	F is N*F1.



% Somme d'une liste

somme([], 0) :- !.
somme([H|T], S) :-
	somme(T, Reste),
	S is Reste + H.

somme2([], S,S).
somme2([X|L],I,S) :-
	J is X+I,
	somme2(L,J,S).



% Fibonacci

fibo(0,0) :- !.
fibo(1,1) :- !.			

fibo(N,F) :-
	N1 is N-1, N2 is N-2,
	fibo(N1, F1),
	fibo(N2, F2),
	F is F1 + F2.

fiboplus(0,0,0) :- !.
fiboplus(1,1,0) :- !.			

fiboplus(N,A,B) :-
	N1 is N-1,
	fiboplus(N1, F1, F2),
	B is F1,
	A is B + F2.



% Palindrome

palindrome(L) :-
	reverse(L, R),
	L == R.



% Dispatch

dispatch(_,[],[],[]).

dispatch(X, [H|L],[H|L1],L2):-
    H =< X,
    dispatch(X, L, L1, L2).

dispatch(X, [H|L], L1, [H|L2]):-
	X < H,
    dispatch(X, L, L1, L2).



% Quicksort

quicksort([], []).
quicksort([H|T], Sorted) :-
	dispatch(H, T, Infeg, Sup),
	quicksort(Infeg, Left),
	quicksort(Sup, Right),
	append(Left, [H|Right], Sorted).

quicksort2([],A,A).
quicksort2([H|T], A, Sorted) :-
	dispatch(H, T, Infeg, Sup),
	quicksort2(Sup, A, SortedRight),
	quicksort2(Infeg, [H|SortedRight], Sorted).



% Décomposition

a_droite(X,[X|T],T).
a_droite(X, [_|T], D) :-
	a_droite(X, T, D).

a_gauche(X, [X|_], []).
a_gauche(X, [H|T], [H|G]) :-
	a_gauche(X, T, G).
