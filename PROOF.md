# Proof: prestigeindeg

## Specification

`run(E, R)`: R lists `Node-InDegree` for every node that appears in E, sorted by descending in-degree and then ascending name.

## Proof

**Correctness.** The node set is the sorted set of edge endpoints. `indeg/3` counts the edges that end at N. As in famerank, msort on `k(−D, N)` gives descending D with ties ordered by name.

**Handshake lemma.** Σ in-degree = |E|, because every edge has exactly one head. The `handshake` lemma checks this on all graphs. Self-loops count once.

**Determinism.** sort, maplist and msort each give one answer.

## Lemmas (machine-checked on all 200 pairs)

- `handshake`
- `every_node_listed`
- `sorted_by_prestige`

## Mechanical evidence

1. `run_tests.pl` checks that `run/2` gives exactly one answer for each of the 200 inputs, and that it equals the expected output. The expected outputs were computed from an independent reference specification, not from this code.
2. Every lemma above holds on all 200 pairs.
3. The runner prints `PROVED` only if both checks pass.
