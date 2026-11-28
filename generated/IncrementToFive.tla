------------------------------ MODULE IncrementToFive ------------------------------
EXTENDS Naturals

VARIABLE x

Init == x = 1

Next == IF x < 5 THEN x' = x + 1 ELSE x' = x

Spec == Init /\ [][Next]_x /\ WF_x(Next)

Liveness == (x = 1) ~> (x = 5) /\ [](x = 5)

 Gold == INSTANCE 1350_Github1037
 GoldSpec == Gold!Spec
=============================================================================