# Ручные изменения в настройках TLC

1. 22_deliver: добавлено ограничение `CONSTRAINT sentSeqNo < 3`.
2. 22_deliver (Gold)**: замена синтаксиса `:=` на `=`, добавлена формула `Spec`.
3. 1127_TCommit: отключена проверка Deadlock.
4. 1148_MessagePassing: отключена проверка Deadlock.
