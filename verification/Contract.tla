---- MODULE Contract ----
\* sync: ad9aca0284679e0faf55a5b3a89f725b791045c0
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@ad9aca0
\* anchor accepted: verification/model.k:5@ad9aca0
\* anchor post: verification/model.k:5@ad9aca0
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {5,9,10,13,14,15,17,18,19,20}
Observed == {5,9,10,13,14,15,17,18,19,20}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@ad9aca0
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
