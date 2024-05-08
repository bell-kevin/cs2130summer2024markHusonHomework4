% Kevin Bell
% Homework 4
% CS 2130
% Dr. Mark Huson
% File: cs2130kevinBellHomework4.pl
% Program - Boolean Algebra: Prolog for logic gates. Simulates a 2-bit adder circuit

% Define the logic gates
and_gate(0, 0, 0).
and_gate(0, 1, 0).
and_gate(1, 0, 0).
and_gate(1, 1, 1).

or_gate(0, 0, 0).
or_gate(0, 1, 1).
or_gate(1, 0, 1).
or_gate(1, 1, 1).

xor_gate(0, 0, 0).
xor_gate(0, 1, 1).
xor_gate(1, 0, 1).
xor_gate(1, 1, 0).

not_gate(0, 1).
not_gate(1, 0).

% Define the adder circuit
adder(A, B, Sum, Carry) :-
    xor_gate(A, B, Sum),
    and_gate(A, B, Carry).

% Define the 2-bit adder circuit
two_bit_adder(A1, A0, B1, B0, S1, S0, C) :-
    adder(A0, B0, S0, C0),
    adder(A1, B1, S1_without_carry, C1),
    adder(S1_without_carry, C0, S1, C2),
    or_gate(C1, C2, C).

% Define the rule for printing the mathematical expression
pmath(A1, A0, B1, B0, S1, S0, C) :-
    two_bit_adder(A1, A0, B1, B0, S1, S0, C),
    write(A1), write(A0), write(" + "), write(B1), write(B0),
    write(" = "), write(S1), write(S0), write(" with a carry of "), writeln(C).
