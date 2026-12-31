# Divergence of polynomial interpolation with sublinear excess degree

**Miles Wiesenthal** · [Preprint](Proof.pdf) · [Lean proof](Solution.lean) · [Verification log](verification.txt)

## Erdős problem 1152

Given the values of a function at n distinct points, exactly one polynomial of degree at most n − 1 fits them. A higher degree gives the interpolator choices. Even an allowance of roughly √n extra coefficients gives more and more freedom as n grows. Can that freedom guarantee convergence almost everywhere?

**No.** Fix any triangular array of nodes in [−1, 1] and any positive sequence εₙ tending to zero. There is one continuous function f such that every sequence of interpolants of degree below (1 + εₙ)n fails to converge to f almost everywhere. This answers [Erdős problem 1152](https://www.erdosproblems.com/1152) affirmatively. The exceptional set can depend on the sequence of interpolants.

## Can you fix one more point?

Two curves hit the same three samples. Close the gap on the right and the gap on the left doubles. What happens with a million samples?

[![Watch on YouTube. Closing the gap at one midpoint doubles the gap at the other. Both curves still hit the three white dots.](explainer/images/two-gaps.gif)](https://www.youtube.com/watch?v=ZlcXtYQg2kQ)

- [Watch on YouTube (7:55)](https://www.youtube.com/watch?v=ZlcXtYQg2kQ)
- [Watch with the three interactive experiments](https://wiesenthal.github.io/erdos-1152/)
- [Read the illustrated guide](explainer/README.md)
- [Download the film with captions (7:55)](https://raw.githubusercontent.com/wiesenthal/erdos-1152/main/explainer/erdos-1152.mp4)
- [Download the interactive version (ZIP)](https://raw.githubusercontent.com/wiesenthal/erdos-1152/main/explainer/erdos-1152-interactive.zip)

Unzip the download and open `interactive.html` in a browser to try all three experiments offline.

## How the argument works

1. On a new row of nodes, change the data by a small amount while preserving all earlier assignments.
2. A finite counting argument controls every choice of the extra coefficients. For each sequence of interpolants, repeated rows shrink the set where all the chosen polynomials stay small.
3. Sum the continuous corrections. Their sizes are summable, so the limit is continuous. The first Borel–Cantelli lemma gives almost-everywhere unboundedness for each sequence.

The paper's module references are section labels in the single Lean file. The headline theorem is `Erdos1152.erdos_1152`. The declaration `published_statement` checks its type again outside the namespace.

## Verification

With elan installed, run the following from this directory.

```sh
lake exe cache get
lake env bash check.sh
```

[Challenge.lean](Challenge.lean) contains the comparison target adapted from [Formal Conjectures](https://github.com/google-deepmind/formal-conjectures/blob/64af9ade5af4cb96ce687c68e57dfc9d61f383c4/FormalConjectures/ErdosProblems/1152.lean). Its one deliberate `sorry` belongs to the question. Solution.lean imports only mathlib and proves the statement independently. The local check uses Lean 4.35.0 and leanchecker with preinstalled dependencies. The Comparator configuration is for external verification.

## Attribution and review

Miles Wiesenthal reports using Astra 6.3. AI assistance included developing the mathematical argument, writing the Lean proof and preparing the manuscript. The preprint has not undergone independent peer review. No claim of priority is made.

The statement is adapted from the Formal Conjectures Authors under Apache 2.0. See [LICENSE](LICENSE).
