% Question 1 - Move the numbers into gray areas

% the possible horizontal moves
possible(X,Y,XX,Y) :-
  number(X,Y,_),
  area(XX,Y,_),
  X != XX.


% possible vertical moves
possible(X,Y,X,YY) :-
  number(X,Y,_),
  area(X,YY,_),
  Y != YY.



% choose one destination for each mumber
1 { target(X,Y,XX,YY) : possible(X,Y,XX,YY) } 1 :-
  number(X,Y,_).

% questoin 2 - fill every gray areas
%

% find all gray areas
gray(A) :- area(_,_,A).

% Check if an area gets a number
filled(A) :- target(X,Y,XX,YY), area(XX,YY,A).


% no empty areas
:- gray(A), not filled(A).

#show target/4.
