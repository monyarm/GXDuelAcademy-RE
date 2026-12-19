.file "_F_080083F8.S"
.thumb
F_080083F8:
    push	{r4, r5, lr}
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldr	r5, =DuelState
    ldr	r3, =DuelState_unk_424
    add	r2, r5, r3
    str	r0, [r2, #0]
    movs	r0, #133
    lsl	r0, r0, #3
    add	r4, r5, r0
    movs	r0, #1
    and	r1, r0
    lsl	r1, r1, #4
    movs	r0, #17
    neg	r0, r0
    ldrb	r2, [r4, #0]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #0]
    bl	F_08081E50
    movs	r0, #32
    ldrb	r3, [r4, #0]
    orr	r0, r3
    strb	r0, [r4, #0]
    ldr	r0, =0xFFFFE03F
    ldrh	r1, [r4, #0]
    and	r0, r1
    strh	r0, [r4, #0]
    ldr	r0, [r4, #0]
    ldr	r1, =0xFFE01FFF
    and	r0, r1
    str	r0, [r4, #0]
    movs	r1, #16
    neg	r1, r1
    add	r0, r1, #0
    ldrb	r2, [r4, #0]
    and	r0, r2
    strb	r0, [r4, #0]
    ldrb	r3, [r5, #0]
    and	r1, r3
    movs	r0, #3
    orr	r1, r0
    strb	r1, [r5, #0]
    ldr	r1, =REG_BLDCNT
    movs	r0, #206
    strh	r0, [r1, #0]
    add	r1, #4
    movs	r0, #0
    strh	r0, [r1, #0]
    bl	F_08096E18
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
