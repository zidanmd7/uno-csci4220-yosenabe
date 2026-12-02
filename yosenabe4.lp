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

% question 3 - prevent paths crossing
%

% find cells along horizontal path
path(X,Y,A,Y) :- 
  target(X,Y,XX,Y),
  cell(A,Y),
  A >= #min { X; XX },
  A <= #max { X; XX }.


% find cell on vertical path
path(X,Y,X,B) :- 
  target(X,Y,X,YY),
  cell(X,B),
  B >= #min { Y; YY },
  B <= #max { Y; YY }.



% prevent two from sharing same path cell
:- path(X1,Y1,A,B), path(X2,Y2,A,B),
  (X1,Y1) != (X2,Y2).



% question 4 - match the goal sums

moved(A,N,X,Y) :- 
  target(X,Y,XX,YY),
  number(X,Y,N),
  area(XX,YY,A).


% sums must match the goals
:- goal(A,G), #sum { N,X,Y : moved(A,N,X,Y) } != G.

#show target/4.
