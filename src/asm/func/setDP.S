.file "setDP.S"
.thumb
SetDP:
    push {lr}
    ldr r1, =BaseMemoryAddr
    ldr r2, =(DuelPoints - BaseMemoryAddr)
    add r1, r2 @ r1 now points to the r0 value
    str r0, [r1] @ set r0 to the value in r0
    bl FUN_SomethingDP
    pop {r0}
    bx r0
    .ltorg
