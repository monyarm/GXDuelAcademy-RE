.file "actionDecrementTurnCounter.S"
.thumb
ActionDecrementTurnCounter:
    push	{r4, lr}
    ldr	r3, =UnkRam_020214E0
    ldrh	r2, [r3, #2]
    ldr	r4, =Duelist
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r2, r0
    asr	r2, r2, #7
    ldr	r0, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    add	r1, #58
    ldrb	r0, [r1, #0]
    sub	r0, #1
    strb	r0, [r1, #0]
    movs	r0, #145
    lsl	r0, r0, #4
    add	r3, r3, r0
    movs	r0, #33
    neg	r0, r0
    ldrb	r1, [r3, #0]
    and	r0, r1
    strb	r0, [r3, #0]
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
