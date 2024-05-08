<a name="readme-top"></a>

# 
Program - Boolean Algebra: Prolog for logic gates
Due: Fri May 10, 2024 11:59pmDue: Fri May 10, 2024 11:59pm
Ungraded, 50 Possible Points50 Points Possible
Attempt
In Progress
NEXT UP: Submit Assignment
Unlimited Attempts Allowed

Why are we doing this?  This demonstrates the ability to use Prolog to simulate circuitry.  Given a large enough library of prebuilt circuits, you could simulate some very complex logic systems.  This particular example implements an adder circuit.  For simplicity, you will build this as a single 2-bit circuit.  An alternative would be to build a 1-bit adder (which you may have done in CS 2810)  and then combine multiple 1-bit adders to make a 32-bit or 64-bit adder circuit. 
Description:  In our readings so far, we have learned that the foundation of electronic circuits is Boolean Algebra, which just happens to be equivalent to Propositional Logic (actually, Predicate Logic because we use variables). 

Purpose: to use logic programming to simulate the operation of a circuit composed of logic gates.

Requirement:   Given the following circuit diagram, implement a Prolog program to simulate the circuit.  Specific requirements:

    Implement each type of gate as a set of FACTS expressing the truth table.
    
    Implement the circuit as a RULE, using the facts for each gate type and variables to represent the input and output  values of each gate.

For more on how to build a circuit see: Representing a Circuit with Prolog .

Circuit Diagram:

![p](https://github.com/bell-kevin/cs2130summer2024markHusonHomework4/blob/main/4.PNG)

Digital circuit with inputs a0, a1, b0, and b1, producing output s0, s1, and cout. This is a logic diagram for a 2-bit adder circuit. NOTE: the zero-bit is the least significant (i.e., the ones digit) while the one-bit is 2 raised to the power of 2 (i.e., the twos digit).

Test your circuit using values from binary math, such as 01 + 11 = 00 with a carry out of 1. And 01 + 10 = 11 with a carry out of 0
Sample Output:  Here is sample output from my program that also prints the algebraic expression. The rule for this is provided below, just add it to your code and make sure you are using the correct digits in the correct place in your call.

?- circuit(A1,A0,B1,B0,S1,S0,Carryout).
 
00 + 00 = 00 with a carry of 0
 
A1 = A0, A0 = B1, B1 = B0, B0 = S1, S1 = S0, S0 = Carryout, Carryout = 0 ;
 
00 + 10 = 10 with a carry of 0
 
A1 = A0, A0 = B0, B0 = S0, S0 = Carryout, Carryout = 0,
B1 = S1, S1 = 1 ;
 
10 + 00 = 10 with a carry of 0
 
A1 = S1, S1 = 1,
A0 = B1, B1 = B0, B0 = S0, S0 = Carryout, Carryout = 0 ;
 
10 + 10 = 00 with a carry of 1
 
A1 = B1, B1 = Carryout, Carryout = 1,
A0 = B0, B0 = S1, S1 = S0, S0 = 0 ;
 
00 + 01 = 01 with a carry of 0
 
A1 = A0, A0 = B1, B1 = S1, S1 = Carryout, Carryout = 0,
B0 = S0, S0 = 1 ;
 
00 + 11 = 11 with a carry of 0
 
A1 = A0, A0 = Carryout, Carryout = 0,
B1 = B0, B0 = S1, S1 = S0, S0 = 1 ;
 
10 + 01 = 11 with a carry of 0
 
A1 = B0, B0 = S1, S1 = S0, S0 = 1,
A0 = B1, B1 = Carryout, Carryout = 0 ;
 
10 + 11 = 01 with a carry of 1
 
A1 = B1, B1 = B0, B0 = S0, S0 = Carryout, Carryout = 1,
A0 = S1, S1 = 0 ;
 
01 + 00 = 01 with a carry of 0
 
A1 = B1, B1 = B0, B0 = S1, S1 = Carryout, Carryout = 0,
A0 = S0, S0 = 1 ;
 
01 + 10 = 11 with a carry of 0
 
A1 = B0, B0 = Carryout, Carryout = 0,
A0 = B1, B1 = S1, S1 = S0, S0 = 1 ;
 
11 + 00 = 11 with a carry of 0
 
A1 = A0, A0 = S1, S1 = S0, S0 = 1,
B1 = B0, B0 = Carryout, Carryout = 0 ;
 
11 + 10 = 01 with a carry of 1
 
A1 = A0, A0 = B1, B1 = S0, S0 = Carryout, Carryout = 1,
B0 = S1, S1 = 0 ;
 
01 + 01 = 10 with a carry of 0
 
A1 = B1, B1 = S0, S0 = Carryout, Carryout = 0,
A0 = B0, B0 = S1, S1 = 1 ;
 
01 + 11 = 00 with a carry of 1
 
A1 = S1, S1 = S0, S0 = 0,
A0 = B1, B1 = B0, B0 = Carryout, Carryout = 1 ;
 
11 + 01 = 00 with a carry of 1
 
A1 = A0, A0 = B0, B0 = Carryout, Carryout = 1,
B1 = S1, S1 = S0, S0 = 0 ;
 
11 + 11 = 10 with a carry of 1
 
A1 = A0, A0 = B1, B1 = B0, B0 = S1, S1 = Carryout, Carryout = 1,
S0 = 0 ;
false.

?- 

Optional code for printing:  Code for printing out the mathematical/algebraic expression as shown in the sample output above. NOTE: I have not found a way to suppress the default output in SWI Prolog, so you will always have the result "true."

pmath(A,B,C,D,E,F,G) :- writeln(' '), write(A), write(B), write(" + "), write(C),
                        write(D), write(" = "), write(E), write(F),
                        write(" with a carry of "), writeln(G), writeln(' ').

 

To suppress the variable values, you can use a query with anonymous variables.  For example:

?- tba(_,_,_,_,_,_,_).
 
00 + 00 = 00 with a carry of 0
 
true ;
 
00 + 10 = 10 with a carry of 0
 
true ;
 
10 + 00 = 10 with a carry of 0
 
true ;
 
10 + 10 = 00 with a carry of 1
 
true ;
 
00 + 01 = 01 with a carry of 0
 
true ;
 
00 + 11 = 11 with a carry of 0
 
true ;
 
10 + 01 = 11 with a carry of 0
 
true ;
 
10 + 11 = 01 with a carry of 1
 
true ;
 
01 + 00 = 01 with a carry of 0
 
true ;
 
01 + 10 = 11 with a carry of 0
 
true ;
 
11 + 00 = 11 with a carry of 0
 
true ;
 
11 + 10 = 01 with a carry of 1
 
true ;
 
01 + 01 = 10 with a carry of 0
 
true ;
 
01 + 11 = 00 with a carry of 1
 
true ;
 
11 + 01 = 00 with a carry of 1
 
true ;
 
11 + 11 = 10 with a carry of 1
 
true ;
false.

?- 

 
Turn-in:  Please turn only your program code file (with a .pl extension).

-----------------------------------------------------------------------------

From CoPilot:

You can test this 2-bit adder circuit with different inputs like this:

?- two_bit_adder(0, 1, 1, 1, S1, S0, C).

This will simulate the addition of the 2-bit binary numbers 01 (decimal 1) and 11 (decimal 3). The variables S1, S0, and C will hold the sum and carry-out of the operation, respectively.



# a.i. prompt

This demonstrates the ability to use Prolog to simulate circuitry. Given a large enough library of prebuilt circuits, you could simulate some very complex logic systems. This particular example implements an adder circuit. For simplicity, you will build this as a single 2-bit circuit. An alternative would be to build a 1-bit adder and then combine multiple 1-bit adders to make a 32-bit or 64-bit adder circuit. Description: In our readings so far, we have learned that the foundation of electronic circuits is Boolean Algebra, which just happens to be equivalent to Propositional Logic (actually, Predicate Logic because we use variables). Purpose: to use logic programming to simulate the operation of a circuit composed of logic gates. Requirement: Given the following circuit diagram, implement a Prolog program to simulate the circuit. Specific requirements: Implement each type of gate as a set of FACTS expressing the truth table. Implement the circuit as a RULE, using the facts for each gate type and variables to represent the input and output values of each gate. For more on how to build a circuit see: Representing a Circuit with Prolog . Circuit Diagram: Digital circuit with inputs a0, a1, b0, and b1, producing output s0, s1, and cout. This is a logic diagram for a 2-bit adder circuit. NOTE: the zero-bit is the least significant (i.e., the ones digit) while the one-bit is 2 raised to the power of 2 (i.e., the twos digit). Test your circuit using values from binary math, such as 01 + 11 = 00 with a carry out of 1. And 01 + 10 = 11 with a carry out of 0 Sample Output: Here is sample output from my program that also prints the algebraic expression. The rule for this is provided below, just add it to your code and make sure you are using the correct digits in the correct place in your call. ?- circuit(A1,A0,B1,B0,S1,S0,Carryout). 00 + 00 = 00 with a carry of 0 A1 = A0, A0 = B1, B1 = B0, B0 = S1, S1 = S0, S0 = Carryout, Carryout = 0 ; 00 + 10 = 10 with a carry of 0 A1 = A0, A0 = B0, B0 = S0, S0 = Carryout, Carryout = 0, B1 = S1, S1 = 1 ; 10 + 00 = 10 with a carry of 0 A1 = S1, S1 = 1, A0 = B1, B1 = B0, B0 = S0, S0 = Carryout, Carryout = 0 ; 10 + 10 = 00 with a carry of 1 A1 = B1, B1 = Carryout, Carryout = 1, A0 = B0, B0 = S1, S1 = S0, S0 = 0 ; 00 + 01 = 01 with a carry of 0 A1 = A0, A0 = B1, B1 = S1, S1 = Carryout, Carryout = 0, B0 = S0, S0 = 1 ; 00 + 11 = 11 with a carry of 0 A1 = A0, A0 = Carryout, Carryout = 0, B1 = B0, B0 = S1, S1 = S0, S0 = 1 ; 10 + 01 = 11 with a carry of 0 A1 = B0, B0 = S1, S1 = S0, S0 = 1, A0 = B1, B1 = Carryout, Carryout = 0 ; 10 + 11 = 01 with a carry of 1 A1 = B1, B1 = B0, B0 = S0, S0 = Carryout, Carryout = 1, A0 = S1, S1 = 0 ; 01 + 00 = 01 with a carry of 0 A1 = B1, B1 = B0, B0 = S1, S1 = Carryout, Carryout = 0, A0 = S0, S0 = 1 ; 01 + 10 = 11 with a carry of 0 A1 = B0, B0 = Carryout, Carryout = 0, A0 = B1, B1 = S1, S1 = S0, S0 = 1 ; 11 + 00 = 11 with a carry of 0 A1 = A0, A0 = S1, S1 = S0, S0 = 1, B1 = B0, B0 = Carryout, Carryout = 0 ; 11 + 10 = 01 with a carry of 1 A1 = A0, A0 = B1, B1 = S0, S0 = Carryout, Carryout = 1, B0 = S1, S1 = 0 ; 01 + 01 = 10 with a carry of 0 A1 = B1, B1 = S0, S0 = Carryout, Carryout = 0, A0 = B0, B0 = S1, S1 = 1 ; 01 + 11 = 00 with a carry of 1 A1 = S1, S1 = S0, S0 = 0, A0 = B1, B1 = B0, B0 = Carryout, Carryout = 1 ; 11 + 01 = 00 with a carry of 1 A1 = A0, A0 = B0, B0 = Carryout, Carryout = 1, B1 = S1, S1 = S0, S0 = 0 ; 11 + 11 = 10 with a carry of 1 A1 = A0, A0 = B1, B1 = B0, B0 = S1, S1 = Carryout, Carryout = 1, S0 = 0 ; false. ?- Optional code for printing: Code for printing out the mathematical/algebraic expression as shown in the sample output above. NOTE: I have not found a way to suppress the default output in SWI Prolog, so you will always have the result "true." pmath(A,B,C,D,E,F,G) :- writeln(' '), write(A), write(B), write(" + "), write(C), write(D), write(" = "), write(E), write(F), write(" with a carry of "), writeln(G), writeln(' '). To suppress the variable values, you can use a query with anonymous variables. For example: ?- tba(_,_,_,_,_,_,_). 00 + 00 = 00 with a carry of 0 true ; 00 + 10 = 10 with a carry of 0 true ; 10 + 00 = 10 with a carry of 0 true ; 10 + 10 = 00 with a carry of 1 true ; 00 + 01 = 01 with a carry of 0 true ; 00 + 11 = 11 with a carry of 0 true ; 10 + 01 = 11 with a carry of 0 true ; 10 + 11 = 01 with a carry of 1 true ; 01 + 00 = 01 with a carry of 0 true ; 01 + 10 = 11 with a carry of 0 true ; 11 + 00 = 11 with a carry of 0 true ; 11 + 10 = 01 with a carry of 1 true ; 01 + 01 = 10 with a carry of 0 true ; 01 + 11 = 00 with a carry of 1 true ; 11 + 01 = 00 with a carry of 1 true ; 11 + 11 = 10 with a carry of 1 true ; false. ?- so now show me the entire code. i also gave the a.i. a screenshot of the cicuit diagram as part of the prompt

== We're Using GitHub Under Protest ==

This project is currently hosted on GitHub.  This is not ideal; GitHub is a
proprietary, trade-secret system that is not Free and Open Souce Software
(FOSS).  We are deeply concerned about using a proprietary system like GitHub
to develop our FOSS project. I have a [website](https://bellKevin.me) where the
project contributors are actively discussing how we can move away from GitHub
in the long term.  We urge you to read about the [Give up GitHub](https://GiveUpGitHub.org) campaign 
from [the Software Freedom Conservancy](https://sfconservancy.org) to understand some of the reasons why GitHub is not 
a good place to host FOSS projects.

If you are a contributor who personally has already quit using GitHub, please
email me at **bellKevin@pm.me** for how to send us contributions without
using GitHub directly.

Any use of this project's code by GitHub Copilot, past or present, is done
without our permission.  We do not consent to GitHub's use of this project's
code in Copilot.

![Logo of the GiveUpGitHub campaign](https://sfconservancy.org/img/GiveUpGitHub.png)

<p align="right">(<a href="#readme-top">back to top</a>)</p>
