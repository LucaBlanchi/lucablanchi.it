A real number is said to be computable if there is an algorithm that can compute it to arbitrary precision.\
Since the algorithms are countable (for example, we can list C programs in lexicographic order), the set of computable numbers is also countably infinite.

We can therefore list all computable numbers in the order in which they appear in the list of algorithms, assigning to each number the first algorithm that computes it.

Given the list of computable numbers, we can construct a new number using Cantor’s diagonal argument. The new number starts with 0 followed by a decimal point. We obtain its decimal digits by changing the nth decimal digit of the nth computable number, for example by adding 1 (and turning 9s into 0s).

This number will therefore be uncomputable, since it differs from every number on the list of all computable numbers.\
Yet we apparently have an algorithm for computing it. This is the paradox.

The trick is that although the ordered list of computable numbers exists, we cannot construct it algorithmically because of the undecidability of the halting problem.

In fact, it should be possible to turn this argument around and prove the undecidability of the halting problem by contradiction.
