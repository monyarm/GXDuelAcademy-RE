.file "_F_0801EF08.S"
.thumb
F_0801EF08:
    push	{r4, lr}
    ldr	r2, =UnkRam_020214E0
    ldr	r0, =UnkRam_02021DED - UnkRam_020214E0
    add	r4, r2, r0
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #25
    cmp	r0, #0
    bne	.L_skip
    movs	r1, #128
    lsl	r1, r1, #8
    ldrh	r0, [r2, #0]
    and	r1, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    neg	r1, r1
    lsr	r1, r1, #31
    lsl	r1, r1, #16
    ldrh	r2, [r2, #2]
    orr	r1, r2
    movs	r0, #35
    bl	SetDuelScreenState
    ldrb	r2, [r4, #0]
    lsl	r1, r2, #25
    lsr	r1, r1, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    movs	r0, #128
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #0]
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #145
    lsl	r0, r0, #4
    add	r1, r2, r0
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
