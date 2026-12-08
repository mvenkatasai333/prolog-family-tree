% Family tree facts
male(john).
male(robert).
male(michael).
male(david).
male(james).
female(linda).
female(sarah).
female(emma).

parent(john, robert).
parent(john, linda).
parent(robert, michael).
parent(robert, sarah).
parent(linda, david).
parent(linda, emma).
parent(michael, james).

% Derived relationships
child(X, Y) :- parent(Y, X).
father(X, Y) :- parent(X, Y), male(X).
mother(X, Y) :- parent(X, Y), female(X).

ancestor(X, Y, 1) :- parent(X, Y).
ancestor(X, Y, N) :-
    parent(X, Z), ancestor(Z, Y, M), N is M + 1.
grandparent(X, Y) :- ancestor(X, Y, 2).

sibling(X, Y) :-
    parent(P, X), parent(P, Y), dif(X, Y).
cousin(X, Y) :-
    parent(P1, X), parent(P2, Y),
    sibling(P1, P2), dif(X, Y).

% Recursive descendant relationship
descendant(X, Y) :- parent(Y, X).
descendant(X, Y) :- parent(Y, Z), descendant(X, Z).

% List queries
children_of(P, L) :-
    findall(X, parent(P, X), R), sort(R, L).
siblings_of(P, L) :-
    findall(X, sibling(P, X), R), sort(R, L).
cousins_of(P, L) :-
    findall(X, cousin(P, X), R), sort(R, L).
descendants_of(P, L) :-
    findall(X, descendant(X, P), R), sort(R, L).
