---------------------------- MODULE MessageDelivery ----------------------------
EXTENDS Naturals, Integers

VARIABLES
    sentSeqNo,      \* next sequence number the sender will produce
    sent,           \* set of all sequence numbers that have been sent
    received,       \* subset of sent messages collected by the receiver
    deliveredSeqNo  \* last sequence number delivered to the client (-1 = none)

vars == <<sentSeqNo, sent, received, deliveredSeqNo>>

Init ==
    /\ sentSeqNo = 0
    /\ sent = {}
    /\ received = {}
    /\ deliveredSeqNo = -1

Send ==
    /\ sentSeqNo < 3   \* ОГРАНИЧЕНИЕ: не больше 3 сообщений
    /\ sent' = sent \cup {sentSeqNo}
    /\ sentSeqNo' = sentSeqNo + 1
    /\ UNCHANGED <<received, deliveredSeqNo>>

Receive ==
    \* Берем ровно ОДНО сообщение за раз, чтобы избежать комбинаторного взрыва
    /\ \E msg \in (sent \ received) : received' = received \cup {msg}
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
    (deliveredSeqNo >= 0) => (deliveredSeqNo \in sent)

Gold == INSTANCE 22_deliver
GoldSpec == Gold!Inv
=============================================================================