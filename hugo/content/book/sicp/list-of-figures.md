---
title: "List of Figures"
weight: 920
matter: back
toc: false
---

## Chapter 1: Building Abstractions with Procedures

- [**Figure 1.1**](/book/sicp/01-building-abstractions-with-procedures/#fig_1-1): Tree representation, showing the value of each subcombination.
- [**Figure 1.2**](/book/sicp/01-building-abstractions-with-procedures/#fig_1-2): Procedural decomposition of the `sqrt` program.
- [**Figure 1.3**](/book/sicp/01-building-abstractions-with-procedures/#fig_1-3): A linear recursive process for computing 6!.
- [**Figure 1.4**](/book/sicp/01-building-abstractions-with-procedures/#fig_1-4): A linear iterative process for computing 6!.
- [**Figure 1.5**](/book/sicp/01-building-abstractions-with-procedures/#fig_1-5): The tree-recursive process generated in computing `(fib 5)`.

## Chapter 2: Building Abstractions with Data

- [**Figure 2.1**](/book/sicp/02-building-abstractions-with-data/#fig_2-1): Data-abstraction barriers in the rational-number package.
- [**Figure 2.2**](/book/sicp/02-building-abstractions-with-data/#fig_2-2): Box-and-pointer representation of `(cons 1 2)`.
- [**Figure 2.3**](/book/sicp/02-building-abstractions-with-data/#fig_2-3): Two ways to combine 1, 2, 3, and 4 using pairs.
- [**Figure 2.4**](/book/sicp/02-building-abstractions-with-data/#fig_2-4): The sequence 1, 2, 3, 4 represented as a chain of pairs.
- [**Figure 2.5**](/book/sicp/02-building-abstractions-with-data/#fig_2-5): Structure formed by `(cons (list 1 2) (list 3 4))`.
- [**Figure 2.6**](/book/sicp/02-building-abstractions-with-data/#fig_2-6): The list structure in figure 2.5 viewed as a tree.
- [**Figure 2.7**](/book/sicp/02-building-abstractions-with-data/#fig_2-7): The signal-flow plans for the procedures `sum-odd-squares` (top) and `even-fibs` (bottom) reveal the commonality between the two programs.
- [**Figure 2.8**](/book/sicp/02-building-abstractions-with-data/#fig_2-8): A solution to the eight-queens puzzle.
- [**Figure 2.9**](/book/sicp/02-building-abstractions-with-data/#fig_2-9): Designs generated with the picture language.
- [**Figure 2.10**](/book/sicp/02-building-abstractions-with-data/#fig_2-10): Images produced by the `wave` painter, with respect to four different frames. The frames, shown with dotted lines, are not part of the images.
- [**Figure 2.11**](/book/sicp/02-building-abstractions-with-data/#fig_2-11): Images of William Barton Rogers, founder and first president of MIT, painted with respect to the same four frames as in figure 2.10 (original image reprinted with the permission of the MIT Museum).
- [**Figure 2.12**](/book/sicp/02-building-abstractions-with-data/#fig_2-12): Creating a complex figure, starting from the `wave` painter of figure 2.10.
- [**Figure 2.13**](/book/sicp/02-building-abstractions-with-data/#fig_2-13): Recursive plans for `right-split` and `corner-split`.
- [**Figure 2.14**](/book/sicp/02-building-abstractions-with-data/#fig_2-14): The recursive operations `right-split` and `corner-split` applied to the painters `wave` and `rogers`. Combining four `corner-split` figures produces symmetric `square-limit` designs as shown in figure 2.9.
- [**Figure 2.15**](/book/sicp/02-building-abstractions-with-data/#fig_2-15): A frame is described by three vectors — an origin and two edges.
- [**Figure 2.16**](/book/sicp/02-building-abstractions-with-data/#fig_2-16): Various binary trees that represent the set { 1,3,5,7,9,11 }.
- [**Figure 2.17**](/book/sicp/02-building-abstractions-with-data/#fig_2-17): Unbalanced tree produced by adjoining 1 through 7 in sequence.
- [**Figure 2.18**](/book/sicp/02-building-abstractions-with-data/#fig_2-18): A Huffman encoding tree.
- [**Figure 2.19**](/book/sicp/02-building-abstractions-with-data/#fig_2-19): Data-abstraction barriers in the complex-number system.
- [**Figure 2.20**](/book/sicp/02-building-abstractions-with-data/#fig_2-20): Complex numbers as points in the plane.
- [**Figure 2.21**](/book/sicp/02-building-abstractions-with-data/#fig_2-21): Structure of the generic complex-arithmetic system.
- [**Figure 2.22**](/book/sicp/02-building-abstractions-with-data/#fig_2-22): Table of operations for the complex-number system.
- [**Figure 2.23**](/book/sicp/02-building-abstractions-with-data/#fig_2-23): Generic arithmetic system.
- [**Figure 2.24**](/book/sicp/02-building-abstractions-with-data/#fig_2-24): Representation of 3 + 4*i* in rectangular form.
- [**Figure 2.25**](/book/sicp/02-building-abstractions-with-data/#fig_2-25): A tower of types.
- [**Figure 2.26**](/book/sicp/02-building-abstractions-with-data/#fig_2-26): Relations among types of geometric figures.

## Chapter 3: Modularity, Objects, and State

- [**Figure 3.1**](/book/sicp/03-modularity-objects-and-state/#fig_3-1): A simple environment structure.
- [**Figure 3.2**](/book/sicp/03-modularity-objects-and-state/#fig_3-2): Environment structure produced by evaluating `(define (square x) (* x x))` in the global environment.
- [**Figure 3.3**](/book/sicp/03-modularity-objects-and-state/#fig_3-3): Environment created by evaluating `(square 5)` in the global environment.
- [**Figure 3.4**](/book/sicp/03-modularity-objects-and-state/#fig_3-4): Procedure objects in the global frame.
- [**Figure 3.5**](/book/sicp/03-modularity-objects-and-state/#fig_3-5): Environments created by evaluating `(f 5)` using the procedures in figure 3.4.
- [**Figure 3.6**](/book/sicp/03-modularity-objects-and-state/#fig_3-6): Result of defining `make-withdraw` in the global environment.
- [**Figure 3.7**](/book/sicp/03-modularity-objects-and-state/#fig_3-7): Result of evaluating `(define W1 (make-withdraw 100))`.
- [**Figure 3.8**](/book/sicp/03-modularity-objects-and-state/#fig_3-8): Environments created by applying the procedure object `W1`.
- [**Figure 3.9**](/book/sicp/03-modularity-objects-and-state/#fig_3-9): Environments after the call to `W1`.
- [**Figure 3.10**](/book/sicp/03-modularity-objects-and-state/#fig_3-10): Using `(define W2 (make-withdraw 100))` to create a second object.
- [**Figure 3.11**](/book/sicp/03-modularity-objects-and-state/#fig_3-11): `Sqrt` procedure with internal definitions.
- [**Figure 3.12**](/book/sicp/03-modularity-objects-and-state/#fig_3-12): Lists `x`: `((a b) c d)` and `y`: `(e f)`.
- [**Figure 3.13**](/book/sicp/03-modularity-objects-and-state/#fig_3-13): Effect of `(set-car! x y)` on the lists in figure 3.12.
- [**Figure 3.14**](/book/sicp/03-modularity-objects-and-state/#fig_3-14): Effect of `(define z (cons y (cdr x)))` on the lists in figure 3.12.
- [**Figure 3.15**](/book/sicp/03-modularity-objects-and-state/#fig_3-15): Effect of `(set-cdr! x y)` on the lists in figure 3.12.
- [**Figure 3.16**](/book/sicp/03-modularity-objects-and-state/#fig_3-16): The list `z1` formed by `(cons x x)`.
- [**Figure 3.17**](/book/sicp/03-modularity-objects-and-state/#fig_3-17): The list `z2` formed by `(cons (list 'a 'b) (list 'a 'b))`.
- [**Figure 3.18**](/book/sicp/03-modularity-objects-and-state/#fig_3-18): Queue operations.
- [**Figure 3.19**](/book/sicp/03-modularity-objects-and-state/#fig_3-19): Implementation of a queue as a list with front and rear pointers.
- [**Figure 3.20**](/book/sicp/03-modularity-objects-and-state/#fig_3-20): Result of using `(insert-queue! q 'd)` on the queue of figure 3.19.
- [**Figure 3.21**](/book/sicp/03-modularity-objects-and-state/#fig_3-21): Result of using `(delete-queue! q)` on the queue of figure 3.20.
- [**Figure 3.22**](/book/sicp/03-modularity-objects-and-state/#fig_3-22): A table represented as a headed list.
- [**Figure 3.23**](/book/sicp/03-modularity-objects-and-state/#fig_3-23): A two-dimensional table.
- [**Figure 3.24**](/book/sicp/03-modularity-objects-and-state/#fig_3-24): Primitive functions in the digital logic simulator.
- [**Figure 3.25**](/book/sicp/03-modularity-objects-and-state/#fig_3-25): A half-adder circuit.
- [**Figure 3.26**](/book/sicp/03-modularity-objects-and-state/#fig_3-26): A full-adder circuit.
- [**Figure 3.27**](/book/sicp/03-modularity-objects-and-state/#fig_3-27): A ripple-carry adder for *n*-bit numbers.
- [**Figure 3.28**](/book/sicp/03-modularity-objects-and-state/#fig_3-28): The relation 9*C* = 5(*F* - 32) expressed as a constraint network.
- [**Figure 3.29**](/book/sicp/03-modularity-objects-and-state/#fig_3-29): Timing diagram showing how interleaving the order of events in two banking withdrawals can lead to an incorrect final balance.
- [**Figure 3.30**](/book/sicp/03-modularity-objects-and-state/#fig_3-30): Concurrent deposits and withdrawals from a joint account in Bank1 and a private account in Bank2.
- [**Figure 3.31**](/book/sicp/03-modularity-objects-and-state/#fig_3-31): The prime sieve viewed as a signal-processing system.
- [**Figure 3.32**](/book/sicp/03-modularity-objects-and-state/#fig_3-32): The `integral` procedure viewed as a signal-processing system.
- [**Figure 3.33**](/book/sicp/03-modularity-objects-and-state/#fig_3-33): An RC circuit and the associated signal-flow diagram.
- [**Figure 3.34**](/book/sicp/03-modularity-objects-and-state/#fig_3-34): An “analog computer circuit” that solves the equation *dy*/*dt* = *f*(*y*).
- [**Figure 3.35**](/book/sicp/03-modularity-objects-and-state/#fig_3-35): Signal-flow diagram for the solution to a second-order linear differential equation.
- [**Figure 3.36**](/book/sicp/03-modularity-objects-and-state/#fig_3-36): A series RLC circuit.
- [**Figure 3.37**](/book/sicp/03-modularity-objects-and-state/#fig_3-37): A signal-flow diagram for the solution to a series RLC circuit.
- [**Figure 3.38**](/book/sicp/03-modularity-objects-and-state/#fig_3-38): A joint bank account, modeled by merging two streams of transaction requests.

## Chapter 4: Metalinguistic Abstraction

- [**Figure 4.1**](/book/sicp/04-metalinguistic-abstraction/#fig_4-1): The `eval`-`apply` cycle exposes the essence of a computer language.
- [**Figure 4.2**](/book/sicp/04-metalinguistic-abstraction/#fig_4-2): The factorial program, viewed as an abstract machine.
- [**Figure 4.3**](/book/sicp/04-metalinguistic-abstraction/#fig_4-3): The evaluator emulating a factorial machine.
- [**Figure 4.4**](/book/sicp/04-metalinguistic-abstraction/#fig_4-4): A query processes a stream of frames.
- [**Figure 4.5**](/book/sicp/04-metalinguistic-abstraction/#fig_4-5): The `and` combination of two queries is produced by operating on the stream of frames in series.
- [**Figure 4.6**](/book/sicp/04-metalinguistic-abstraction/#fig_4-6): The `or` combination of two queries is produced by operating on the stream of frames in parallel and merging the results.

## Chapter 5: Computing with Register Machines

- [**Figure 5.1**](/book/sicp/05-computing-with-register-machines/#fig_5-1): Data paths for a GCD machine.
- [**Figure 5.2**](/book/sicp/05-computing-with-register-machines/#fig_5-2): Controller for a GCD machine.
- [**Figure 5.3**](/book/sicp/05-computing-with-register-machines/#fig_5-3): A specification of the GCD machine.
- [**Figure 5.4**](/book/sicp/05-computing-with-register-machines/#fig_5-4): A GCD machine that reads inputs and prints results.
- [**Figure 5.5**](/book/sicp/05-computing-with-register-machines/#fig_5-5): Data paths and controller for the elaborated GCD machine.
- [**Figure 5.6**](/book/sicp/05-computing-with-register-machines/#fig_5-6): Controller instruction sequence for the GCD machine in figure 5.5.
- [**Figure 5.7**](/book/sicp/05-computing-with-register-machines/#fig_5-7): Portions of the data paths and controller sequence for a machine with two GCD computations.
- [**Figure 5.8**](/book/sicp/05-computing-with-register-machines/#fig_5-8): Portions of the controller sequence for a machine that uses the same data-path components for two different GCD computations.
- [**Figure 5.9**](/book/sicp/05-computing-with-register-machines/#fig_5-9): Using a `continue` register to avoid the duplicate controller sequence in figure 5.8.
- [**Figure 5.10**](/book/sicp/05-computing-with-register-machines/#fig_5-10): Assigning labels to the `continue` register simplifies and generalizes the strategy shown in figure 5.9.
- [**Figure 5.11**](/book/sicp/05-computing-with-register-machines/#fig_5-11): A recursive factorial machine.
- [**Figure 5.12**](/book/sicp/05-computing-with-register-machines/#fig_5-12): Controller for a machine to compute Fibonacci numbers.
- [**Figure 5.13**](/book/sicp/05-computing-with-register-machines/#fig_5-13): The `make-new-machine` procedure, which implements the basic machine model.
- [**Figure 5.14**](/book/sicp/05-computing-with-register-machines/#fig_5-14): Box-and-pointer and memory-vector representations of the list `((1 2) 3 4)`.
- [**Figure 5.15**](/book/sicp/05-computing-with-register-machines/#fig_5-15): Reconfiguration of memory by the garbage-collection process.
- [**Figure 5.16**](/book/sicp/05-computing-with-register-machines/#fig_5-16): A silicon-chip implementation of an evaluator for Scheme.
- [**Figure 5.17**](/book/sicp/05-computing-with-register-machines/#fig_5-17): Compilation of the definition of the `factorial` procedure (continued on next page).
- [**Figure 5.18**](/book/sicp/05-computing-with-register-machines/#fig_5-18): An example of compiler output (continued on next page). See exercise 5.35.
