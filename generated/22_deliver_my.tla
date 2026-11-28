---- MODULE 22_deliver_my ----
EXTENDS Integers, TLC

VARIABLES sentSeqNo, sent, received, deliveredSeqNo

vars == <<sentSeqNo, sent, received, deliveredSeqNo>>

Init ==
    /\ sentSeqNo = 0
    /\ sent = {}
    /\ received = {}
    /\ deliveredSeqNo = -1

Send ==
    /\ sentSeqNo < 3
    /\ sent' = sent \union {sentSeqNo}
    /\ sentSeqNo' = sentSeqNo + 1
    /\ UNCHANGED <<received, deliveredSeqNo>>

Receive ==
    /\ \E msgs \in SUBSET (sent \ received):
        received' = received \union msgs
    /\ UNCHANGED <<sentSeqNo, sent, deliveredSeqNo>>

Deliver ==
    /\ (deliveredSeqNo + 1) \in received
    /\ deliveredSeqNo' = deliveredSeqNo + 1
    /\ UNCHANGED <<sentSeqNo, sent, received>>

Next ==
    \/ Send
    \/ Receive
    \/ Deliver

Spec == Init /\ [][Next]_vars

Inv ==
    (deliveredSeqNo >= 0) => deliveredSeqNo \in sent

Gold == INSTANCE deliver WITH sentSeqNo <- sentSeqNo, sent <- sent, received <- received, deliveredSeqNo <- deliveredSeqNo
GoldSpec == Gold!Inv
====
