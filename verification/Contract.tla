---- MODULE Contract ----
\* sync: c2b8dca5673190c8b4f6df479604513af097113c
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@c2b8dca
\* anchor accepted: verification/model.k:5@c2b8dca
\* anchor post: verification/model.k:5@c2b8dca
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {17,21}
Observed == {17,21}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@c2b8dca
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
