---- MODULE 1148_my ----
EXTENDS Integers, TLC

VARIABLES msgs

vars == <<msgs>>

Messages == {1, 2, 3}

Init ==
    msgs = [m \in Messages |-> 0]

Send(m) ==
    /\ msgs[m] = 0
    /\ msgs' = [msgs EXCEPT ![m] = 1]

Receive(m) ==
    /\ msgs[m] > 0
    /\ msgs' = [msgs EXCEPT ![m] = msgs[m] - 1]

Lose(m) ==
    /\ msgs[m] > 0
    /\ msgs' = [msgs EXCEPT ![m] = -1]

Next ==
    \/ \E m \in Messages : Send(m)
    \/ \E m \in Messages : Receive(m)
    \/ \E m \in Messages : Lose(m)

Spec == Init /\ [][Next]_vars

TypeOK ==
    msgs \in [Messages -> -1..1]

====
