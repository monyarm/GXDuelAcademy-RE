.file "setDuelScreenState.S"
.thumb
SetDuelScreenState:
    push	{r4, lr}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r4, =DuelState
    movs	r2, #127
    and	r0, r2
    lsl	r0, r0, #13
    ldr	r2, [r4, #0]
    ldr	r3, =~DuelState_unk_0_13_MASK
    and	r2, r3
    orr	r2, r0
    str	r2, [r4, #0]
    str	r1, [r4, #8]
    movs	r0, #0
    strb	r0, [r4, #14]
    strb	r0, [r4, #15]
    movs	r0, #16
    ldrb	r1, [r4, #1]
    orr	r0, r1
    strb	r0, [r4, #1]
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
