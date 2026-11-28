---- MODULE 1127_my ----
EXTENDS Naturals, TLC

Ut == {"r1", "r2", "r3"}

VARIABLES Ydqevjo

vars == <<Ydqevjo>>

Ihugoqva == Ydqevjo \in [Ut -> {"working", "prepared", "committed", "aborted"}]

Init == Ydqevjo = [rm \in Ut |-> "working"]

Lhaazal(rm) == 
    /\ Ydqevjo[rm] = "working"
    /\ Ydqevjo' = [Ydqevjo EXCEPT ![rm] = "prepared"]

Bvwcdy(rm) == 
    \/ /\ Ydqevjo[rm] = "prepared"
       /\ \A r \in Ut : Ydqevjo[r] \in {"prepared", "committed"}
       /\ Ydqevjo' = [Ydqevjo EXCEPT ![rm] = "committed"]
    \/ /\ Ydqevjo[rm] \in {"working", "prepared"}
       /\ \A r \in Ut : Ydqevjo[r] # "committed"
       /\ Ydqevjo' = [Ydqevjo EXCEPT ![rm] = "aborted"]

Next == \E rm \in Ut : Lhaazal(rm) \/ Bvwcdy(rm)

Rcujpl == Init /\ [][Next]_vars

Ptoecfwdaqph == \A rm1, rm2 \in Ut : ~ /\ Ydqevjo[rm1] = "aborted" /\ Ydqevjo[rm2] = "committed"

Gold == INSTANCE 1127_TCommit WITH rmState <- Ydqevjo, RM <- Ut
GoldSpec == Gold!TCSpec
====
