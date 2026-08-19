.file "incrementDP.S"
.thumb
Increment_Duel_Points:
    push {lr}
    ldr r1, =BaseMemoryAddr
    ldr r3, =(DuelPoints - BaseMemoryAddr)
    add r2, r1, r3 @ Calculate Duel_Points address
    ldr r1, [r2]
    add r1, r0 @ Add value to current points
    ldr r0, =MaxIntMinusOne
    cmp r1, r0 @ Check if limit exceeded
    bhi .L_overflow
    str r1, [r2]
    b .L_exit
.ltorg
.L_overflow:
    ldr r0, =MaxInt
    str r0, [r2] @ Clamp to max points
.L_exit:
    bl FUN_SomethingDP
    pop {r0}
    bx r0
.ltorg
