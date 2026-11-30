# prestigeindeg

Citation prestige by in-degree

Ranks every repository in a citation or dependency graph `From-To` by how many edges point to it. This in-degree prestige is the first-order term of PageRank.

Based on: Prestige (prestige), Fame (fame)

## Usage

```prolog
?- consult('prestigeindeg.pl').

?- run([a-b], Out).
Out = [b-1,a-0].

?- run([a-a], Out).
Out = [a-1].

?- run([a-b,c-b,b-a], Out).
Out = [b-2,a-1,c-0].

```

## Tests and proof

```
swipl run_tests.pl
```

Runs the 200 input/output pairs in `io.pl`, checking that each answer is correct and is the only answer, then checks the lemmas in `lemmas.pl` on every pair. See `PROOF.md` for the correctness and termination proof.

## Files

- `prestigeindeg.pl` — the program (`run/2` is the entry point)
- `io.pl` — 200 input/output pairs
- `lemmas.pl` — machine-checked lemmas
- `run_tests.pl` — test and lemma runner
- `PROOF.md` — proof of correctness and termination
