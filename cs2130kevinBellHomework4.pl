% Kevin Bell
% Homework 4
% CS 2130
% Dr. Mark Huson
% File: cs2130kevinBellHomework4.pl
% Program - Boolean Algebra: Prolog for logic gates. Simulates a 2-bit binary full adder circuit

% Define the logic gates

% Facts for AND gate
and_gate(0, 0, 0).
and_gate(0, 1, 0).
and_gate(1, 0, 0).
and_gate(1, 1, 1).

% Facts for OR gate
or_gate(0, 0, 0).
or_gate(0, 1, 1).
or_gate(1, 0, 1).
or_gate(1, 1, 1).

% Facts for NOT gate
not_gate(0, 1).
not_gate(1, 0).


% Define the print rule
pmath(A,B,C,D,E,F,G) :- writeln(' '), write(A), write(B), write(" + "), write(C),
                        write(D), write(" = "), write(E), write(F),
                        write(" with a carry of "), writeln(G), writeln(' ').

% Define the half adder rule
half_adder(A, B, Sum, Carry) :-
    not_gate(B, NotB),
    and_gate(A, NotB, Term1),
    not_gate(A, NotA),
    and_gate(NotA, B, Term2),
    or_gate(Term1, Term2, Sum),
    and_gate(A, B, Carry).

% Define the full adder rule
full_adder(A, B, Cin, Sum, Carryout) :-
    half_adder(A, B, S, C1),
    half_adder(Cin, S, Sum, C2),
    or_gate(C1, C2, Carryout).

% Define the 2-bit adder rule
circuit(A1, A0, B1, B0, S1, S0, Carryout) :-
    full_adder(A0, B0, 0, S0, C1),
    full_adder(A1, B1, C1, S1, Carryout),
    pmath(A1, A0, B1, B0, S1, S0, Carryout).
