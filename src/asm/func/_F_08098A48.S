.file "_F_08098A48.S"
.thumb
F_08098A48:
    push	{r4, lr}
    movs	r0, #2
    bl	F_08098960
    ldr	r2, =DuelFieldState
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #26]
    and	r0, r1
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r2, #26]
    ldrh	r3, [r2, #28]
    lsl	r0, r3, #20
    lsr	r0, r0, #20
    ldr	r1, =0x00000F7F
    and	r1, r0
    ldr	r0, =~DuelFieldState_unk_1C_0_MASK
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #28]
    movs	r0, #33
    neg	r0, r0
    ldrb	r4, [r2, #29]
    and	r0, r4
    movs	r1, #65
    neg	r1, r1
    and	r0, r1
    movs	r1, #127
    and	r0, r1
    strb	r0, [r2, #29]
    movs	r1, #0
    strh	r1, [r2, #30]
    add	r3, r2, #0
    add	r3, #34
    movs	r0, #15
    ldrb	r4, [r3, #0]
    orr	r0, r4
    strb	r0, [r3, #0]
    strh	r1, [r2, #10]
    strh	r1, [r2, #12]
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
