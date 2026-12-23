# Two infinitude results conditional on Ashter’s representation conjecture

## Original statement

For a positive integer $n$ let $a(n)$ count the ordered pairs of primes $(p,q)$ such that
$$p+q=6n,\qquad 2p+1\ \text{and}\ 4q+1\ \text{are prime}.$$
The roles of the summands are fixed. They may be equal.

Assume $a(n)>0$ for every positive integer $n$. Then there are infinitely many primes $p$ for which $2p+1$ is prime, and there are infinitely many primes $q$ for which $4q+1$ is prime.

## Source or original work

Ali Ashter gives the implication and a density argument in A397526. The two sets are described in A005384 and A023212. The argument assumes the full representation conjecture.

## Definitions and assumptions

The hypothesis concerns all positive multiples of six. For each of the two sets, infinitude means that its members exceed any prescribed bound.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Representing multiples of six by primes with two different prime conditions

https://raw.githubusercontent.com/oeis/oeisdata/9b59c758280f870fb681f548fc4827e5ee2fc91c/seq/A397/A397526.seq

Paper 6b2ba51848baa47a9b8b4393 / 5 / root

SHA-256: 601cfcb3ce92bb4da0e944e10cdcbdbbf789645c5ca1761a9e77f2d050f60346

Ali Ashter, OEIS A397526, revision twenty, lines five through eight, both infinitude conclusions conditional on the conjecture.

%N A397526 Number of ways to write 6*n as p + q, where p and q are primes such that 2*p+1 and 4*q+1 are also prime.
%C A397526 For p > 3, 2*p+1 prime forces p == 2 (mod 3), and for q > 3, 4*q+1 prime forces q == 1 (mod 3); hence p + q is a multiple of 6 whenever p, q > 3, which is why only multiples of 6 are considered.
%C A397526 Conjecture: a(n) > 0 for all n > 0.
%C A397526 The conjecture implies that there are infinitely many Sophie Germain primes (A005384) and infinitely many primes q with 4*q+1 prime (A023212): if either set were finite, the other would contain m - s for some fixed s for a positive proportion of multiples m of 6, contradicting the fact that the primes have density zero.
