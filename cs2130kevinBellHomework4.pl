% Kevin Bell
% Homework 4
% CS 2130
% Dr. Mark Huson
% File: cs2130kevinBellHomework4.pl
% Program - Boolean Algebra: Prolog for logic gates. Simulates a 2-bit binary full adder circuit

% Facts for AND gate
and(0, 0, 0).
and(0, 1, 0).
and(1, 0, 0).
and(1, 1, 1).

% Facts for OR gate
or(0, 0, 0).
or(0, 1, 1).
or(1, 0, 1).
or(1, 1, 1).

% Facts for XOR gate
xor(0 ,0 ,0).
xor(0 ,1 ,1).
xor(1 ,0 ,1).
xor(1 ,1 ,0).

% Rule to simulate the given circuit diagram
circuit(A1,A0,B1,B0,S1,S0,Carryout) :-
    xor(A0, B0, S0),  % XOR gate for S0
    and(A0, B0, Carry0),  % AND gate for Carry0
    xor(A1, B1, S1WithoutCarry),  % XOR gate for S1 without considering Carry0
    and(A1, B1, Carry1),  % AND gate for Carry1
    xor(S1WithoutCarry, Carry0, S1),  % XOR gate for final S1 considering Carry0
    or(Carry0, Carry1, Carryout),  % OR gate for final Carryout
    writeln('').  % Add a new line space after the output

% Optional code for printing mathematical/algebraic expression as shown in sample output above.
pmath(A1,A0,B1,B0,S1,S0,Carryout) :-
    write(A1), write(A0),
    write(" + "),
    write(B1), write(B0),
    write(" = "),
    write(S1), write(S0),
    write(" with a carry of "), writeln(Carryout),
    writeln('').  % Add a new line space after the output

% Rule to compute and print the results
compute_and_print(A1,A0,B1,B0,S1,S0,Carryout) :-
    circuit(A1,A0,B1,B0,S1,S0,Carryout),
    pmath(A1,A0,B1,B0,S1,S0,Carryout).
