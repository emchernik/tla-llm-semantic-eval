---- MODULE 19_my ----
EXTENDS Naturals, Sequences, TLC

VARIABLES msgs, found3, foundC

vars == <<msgs, found3, foundC>>

Ints == {1, 2, 3}
Strs == {"a", "b", "c"}

Messages == [int |-> [x: Ints], str |-> [y: Strs]]

Init ==
    /\ msgs = [int |-> {}, str |-> {}]
    /\ found3 = FALSE
    /\ foundC = FALSE

AddIntMsg ==
    /\ \E v \in Ints:
        msgs' = [msgs EXCEPT !.int = msgs.int \union {[x |-> v]}]
    /\ UNCHANGED <<found3, foundC>>

CheckIntMsg ==
    /\ \E m \in msgs.int:
        /\ found3' = (m.x = 3)
        /\ msgs' = [msgs EXCEPT !.int = msgs.int \ {m}]
    /\ UNCHANGED foundC

AddStrMsg ==
    /\ \E v \in Strs:
        msgs' = [msgs EXCEPT !.str = msgs.str \union {[y |-> v]}]
    /\ UNCHANGED <<found3, foundC>>

CheckStrMsg ==
    /\ \E m \in msgs.str:
        /\ foundC' = (m.y = "c")
        /\ msgs' = [msgs EXCEPT !.str = msgs.str \ {m}]
    /\ UNCHANGED found3

Next ==
    \/ AddIntMsg
    \/ CheckIntMsg
    \/ AddStrMsg
    \/ CheckStrMsg

Spec == Init /\ [][Next]_vars

TypeOk ==
    /\ msgs.int \subseteq Messages.int
    /\ msgs.str \subseteq Messages.str
    
    Gold == INSTANCE 19_MsgSetNew WITH msgs <- msgs, found3 <- found3, foundC <- foundC
GoldSpec == Gold!TypeOk

====
