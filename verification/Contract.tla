---- MODULE Contract ----
\* sync: 9d2e3649429e7ed25ddf7a5598be6fbdb0fa9739
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@9d2e364
\* anchor accepted: verification/model.k:5@9d2e364
\* anchor post: verification/model.k:5@9d2e364
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {10,11,14,15}
Observed == {10,11,14,15}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@9d2e364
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
