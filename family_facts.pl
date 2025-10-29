% База фактов о семье

% Мужчины
male(иван).
male(пётр).
male(сергей).
male(андрей).
male(михаил).

% Женщины
female(мария).
female(ольга).
female(анна).
female(екатерина).
female(дарья).

% Родительские отношения
parent(иван, пётр).
parent(иван, ольга).
parent(мария, пётр).
parent(мария, ольга).
parent(пётр, анна).
parent(пётр, сергей).
parent(ольга, анна).
parent(ольга, сергей).
parent(сергей, дарья).
parent(екатерина, дарья).
parent(андрей, миша).
parent(анна, миша).

% Браки
married(иван, мария).
married(пётр, ольга).
married(сергей, екатерина).
married(андрей, анна).

% Правила
father(X, Y) :- male(X), parent(X, Y).
mother(X, Y) :- female(X), parent(X, Y).
grandfather(X, Z) :- male(X), parent(X, Y), parent(Y, Z).
grandmother(X, Z) :- female(X), parent(X, Y), parent(Y, Z).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- male(X), sibling(X, Y).
sister(X, Y) :- female(X), sibling(X, Y).