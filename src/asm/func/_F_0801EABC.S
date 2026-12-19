.file "_F_0801EABC.S"
.thumb
F_0801EABC:
    push	{r4, lr}
    ldr	r4, =PlayerDuelData
    ldr	r0, =EffectContext
    ldr	r1, =0x0000092C
    bl	FastClearMemory
    ldr	r2, =UnkRam_020214E0
    ldrh	r1, [r2, #4]
    lsl	r0, r1, #16
    ldrh	r1, [r2, #2]
    orr	r0, r1
    str	r0, [r4, #0]
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r1, r4, r0
    ldrh	r0, [r2, #6]
    str	r0, [r1, #0]
    ldr	r1, =UnkRam_0202787E - PlayerDuelData
    add	r4, r4, r1
    movs	r0, #29
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    movs	r1, #24
    orr	r0, r1
    strb	r0, [r4, #0]
    movs	r0, #145
    lsl	r0, r0, #4
    add	r2, r2, r0
    movs	r0, #33
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    strb	r0, [r2, #0]
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
