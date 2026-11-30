% Machine-checked lemmas for prestigeindeg: each lemma(Name, In, Out) must hold
% for every io(In, Out) pair (see PROOF.md).

lemma_name(handshake).
lemma_name(every_node_listed).
lemma_name(sorted_by_prestige).

lemma(handshake, E, R) :- pairs_values(R, Ds), sum_list(Ds, S), length(E, S).
lemma(every_node_listed, E, R) :- forall(member(A-B, E), (memberchk(A-_, R), memberchk(B-_, R))).
lemma(sorted_by_prestige, _, R) :- pairs_values(R, Ds), msort(Ds, A), reverse(A, D2), D2 == Ds.
