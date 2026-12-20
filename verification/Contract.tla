---- MODULE Contract ----
\* sync: 1b455c1bde607e0f9e88739dfe77aafa6e1d65b6
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@1b455c1
\* anchor accepted: verification/model.k:5@1b455c1
\* anchor post: verification/model.k:5@1b455c1
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {5,9,10,13,14,15,17,18,19,20}
Observed == {5,9,10,13,14,15,17,18,19,20}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@1b455c1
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
