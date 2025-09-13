/* =========
   Family Tree in Prolog
   Facts + Rules: parent, male, female, grandparent, sibling, cousin, ancestor/descendant
   Plus helper queries that return lists (children_of/2, siblings_of/2, descendants_of/2)
   ========= */

/* --------
   Basic facts
   -------- */
male(george).
male(john).
male(mark).
male(bob).
male(peter).

female(susan).
female(mary).
female(linda).
female(alice).
female(carol).
female(nora).


/* Parent relationships */
parent(george, john).
parent(susan,  john).
parent(george, mark).
parent(susan,  mark).

parent(john,  alice).
parent(mary,  alice).
parent(john,  bob).
parent(mary,  bob).

parent(mark,  carol).
parent(linda, carol).

parent(alice, nora).
parent(peter, nora).

/* --------
   Derived relationships (rules)
   -------- */

/* child/2: Child is child of Parent */
child(Child, Parent) :- parent(Parent, Child).

/* father/2 and mother/2 (not required, but handy) */
father(F, C) :- male(F), parent(F, C).
mother(M, C) :- female(M), parent(M, C).

/* grandparent/2: X is grandparent of Y if X is parent of Z and Z parent of Y */
grandparent(X, Y) :- parent(X, Z), parent(Z, Y).

/* sibling/2: X and Y share at least one parent and are not the same person */
sibling(X, Y) :-
    parent(P, X),
    parent(P, Y),
    X \= Y.

/* cousin/2: X and Y have parents who are siblings */
cousin(X, Y) :-
    parent(PX, X),
    parent(PY, Y),
    sibling(PX, PY),
    X \= Y.

/* ancestor/2: recursive definition */
ancestor(A, D) :- parent(A, D).
ancestor(A, D) :- parent(A, Z), ancestor(Z, D).

/* descendant/2: inverse of ancestor */
descendant(D, A) :- ancestor(A, D).

/* --------
   Helper queries that return lists
   -------- */

/* children_of(Person, ChildrenList) */
children_of(P, Children) :-
    findall(C, parent(P, C), L),
    sort(L, Children).

/* siblings_of(Person, SiblingsList) */
siblings_of(X, Sibs) :-
    findall(S, (sibling(X, S)), L),
    sort(L, Sibs).

/* descendants_of(Person, DescList) */
descendants_of(P, Desc) :-
    setof(D, descendant(D, P), Desc), !.
descendants_of(_, []).  % if none found
