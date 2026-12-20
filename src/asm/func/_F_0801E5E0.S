.file "_F_0801E5E0.S"
.thumb
F_0801E5E0:
    push	{r4, r5, r6, lr}
    add	r3, r0, #0
    ldr	r4, =UnkRam_020214E0
    ldr	r0, =UnkRam_02021DED - UnkRam_020214E0
    add	r5, r4, r0
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #25
    cmp	r0, #0
    bne	.L_skip
    ldr	r2, =Duelist
    ldr	r6, =UnkRam_0202787E - Duelist
    add	r2, r2, r6
    movs	r0, #7
    add	r1, r3, #0
    and	r1, r0
    lsl	r1, r1, #2
    movs	r0, #29
    neg	r0, r0
    ldrb	r6, [r2, #0]
    and	r0, r6
    orr	r0, r1
    strb	r0, [r2, #0]
    lsl	r0, r3, #16
    lsr	r1, r0, #16
    movs	r0, #128
    lsl	r0, r0, #8
    ldrh	r4, [r4, #0]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #128
    lsl	r0, r0, #9
    orr	r1, r0
.L_skip_2:
    movs	r0, #9
    bl	SetDuelScreenState
    ldrb	r2, [r5, #0]
    lsl	r1, r2, #25
    lsr	r1, r1, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    movs	r0, #128
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r5, #0]
    b	.L_return
    .ltorg
.L_skip:
    bl	RefreshAllCardStats
    movs	r0, #145
    lsl	r0, r0, #4
    add	r1, r4, r0
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
