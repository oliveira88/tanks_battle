% Tanque All Games Tora
:- module(tanque0, [obter_controles/2]).
:- dynamic score_anterior/1.
score_anterior(100).
troca(0, 1).
troca(1, 0).


obter_controles([X,Y,ANGLE,S1,S2,S3,S4,S5,S6,SCORE], [0, 1, 0, 0, BOOM]):-
  (S1 > 0.75;
  S2 > 0.75;
  S3 > 0.75;
  S4 > 0.75;
  S5 > 0.75),
  BOOM is 1,!.
obter_controles([X,Y,ANGLE,S1,S2,S3,S4,S5,S6,SCORE], [FORWARD, REVERSE, LEFT, RIGHT, BOOM]):-
  S6 > 0.5,
  FORWARD is 1,
  REVERSE is 0,
  LEFT is 0,
  RIGHT is 0,
  BOOM is 1,!.
obter_controles([X,Y,ANGLE,S1,S2,S3,S4,S5,S6,SCORE], [FORWARD, REVERSE, LEFT, RIGHT, BOOM]):-
  S6 > 0.2,
  random_between(0,1,AA),
  troca(AA, BB),
  FORWARD is 1,
  REVERSE is 0,
  LEFT is AA,
  RIGHT is BB,
  BOOM is 1,!.
% obter_controles([X,Y,ANGLE,S1,S2,S3,S4,S5,S6,SCORE], [0, 0, 0, 0, BOOM]):-
%   S3 > 0,
%   score_anterior(ScoreAnterior),
%   SCORE = ScoreAnterior,
%   retract(score_anterior(_)),
%   asserta(score_anterior(ScoreAtual)),
%   BOOM is 1.
obter_controles([X,Y,ANGLE,S1,S2,S3,S4,S5,S6,SCORE], [FORWARD, REVERSE, LEFT, RIGHT, BOOM]):-
  PI is 3.1416,
  S1 > 0,
  ANGU is ANGLE + PI/2,
  ANGLE =< ANGU,
  FORWARD is 0,
  REVERSE is 1,
  LEFT is 0,
  RIGHT is 1,
  BOOM is 1,!.

obter_controles([X,Y,ANGLE,S1,S2,S3,S4,S5,S6,SCORE], [FORWARD, REVERSE, LEFT, RIGHT, BOOM]):-
  PI is 3.1416,
  S2 > 0,
  ANGU is ANGLE + PI/4,
  ANGLE =< ANGU,
  FORWARD is 0,
  REVERSE is 1,
  LEFT is 0,
  RIGHT is 1,
  BOOM is 1,!.

obter_controles([X,Y,ANGLE,S1,S2,S3,S4,S5,S6,SCORE], [FORWARD, REVERSE, LEFT, RIGHT, BOOM]):-
  PI is 3.1416,
  S4 > 0,
  ANGU is ANGLE - PI/2,
  ANGLE >= ANGU,
  FORWARD is 0,
  REVERSE is 1,
  LEFT is 1,
  RIGHT is 0,
  BOOM is 1,!.

obter_controles([X,Y,ANGLE,S1,S2,S3,S4,S5,S6,SCORE], [FORWARD, REVERSE, LEFT, RIGHT, BOOM]):-
  PI is 3.1416,
  S5 > 0,
  ANGU is ANGLE - PI/4,
  ANGLE >= ANGU,
  FORWARD is 0,
  REVERSE is 1,
  LEFT is 1,
  RIGHT is 0,
  BOOM is 1,!.

obter_controles([X,Y,ANGLE,S1,S2,S3,S4,S5,S6,SCORE], [FORWARD, REVERSE, LEFT, RIGHT, BOOM]) :-
  random_between(0,1,Executar),
  Executar > 0,
  random_between(0,1,AA),
  random_between(0,1,BB),
  FORWARD is AA,
  REVERSE is BB,
  LEFT is AA,
  RIGHT is BB,
  BOOM is 1.

obter_controles([X,Y,ANGLE,S1,S2,S3,S4,S5,S6,SCORE], [0, 0, 0, 0, 1]).

% obter_controles([X,Y,ANGLE,S1,S2,S3,S4,S5,S6,SCORE], [FORWARD, REVERSE, LEFT, RIGHT, BOOM]):-
%   score_anterior(ScoreAnterior),
%   (SCORE < ScoreAnterior -> retract(score_anterior(_)), asserta(score_anterior(ScoreAtual)), FORWARD is 1, REVERSE is 0, LEFT is 1, RIGHT is 0, BOOM is 1;
%     FORWARD is 0,REVERSE is 0,LEFT is 0,RIGHT is 0,BOOM is 1
%   ).
% obter_controles([_,_,ANGLE,S1,_,_,_,_,_,_], [1, 0, 1, 0, 1]) :- S6 > 0.


