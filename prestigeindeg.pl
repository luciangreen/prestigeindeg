%% prestigeindeg - Citation prestige by in-degree
%% Based on: Prestige (prestige), Fame (fame)
%% Author: Lucian Green, with Claude (Opus 5.5)

run(Edges, Ranked) :-
    findall(N, (member(A-B, Edges), (N = A ; N = B)), Ns0), sort(Ns0, Ns),
    maplist(indeg(Edges), Ns, Ks),
    msort(Ks, Sorted),
    maplist(unkey, Sorted, Ranked).

indeg(Edges, N, k(Neg, N)) :- aggregate_all(count, member(_-N, Edges), D), Neg is -D.
unkey(k(Neg, N), N-D) :- D is -Neg.
