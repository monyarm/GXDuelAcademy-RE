.file "_F_0801E4F0.S"
.thumb
F_0801E4F0:
    push	{r4, r5, lr}
    ldr	r3, =UnkRam_020214E0
    ldr	r0, =UnkRam_02021DED - UnkRam_020214E0
    add	r4, r3, r0
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #25
    lsr	r0, r0, #25
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    beq	.L_skip_2
    movs	r2, #145
    lsl	r2, r2, #4
    add	r1, r3, r2
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    b	.L_return
    .ltorg
.L_skip:
    ldr	r2, =Duelist
    ldr	r0, =UnkRam_0202787E - Duelist
    add	r2, r2, r0
    movs	r0, #29
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #12
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #128
    lsl	r0, r0, #8
    ldrh	r3, [r3, #0]
    and	r0, r3
    movs	r1, #3
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r1, =0x00010003
.L_skip_3:
    movs	r0, #10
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
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    bl	RefreshAllCardStats
    ldr	r1, =Duelist
    ldr	r2, =UnkRam_0202787E - Duelist
    add	r1, r1, r2
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_4
    movs	r5, #0
    b	.L_skip_5
    .ltorg
.L_loop:
    add	r5, #1
.L_skip_5:
    cmp	r5, #4
    bgt	.L_skip_4
    lsl	r0, r5, #24
    lsr	r4, r0, #16
    add	r0, r4, #0
    bl	F_08008C6C
    movs	r1, #10
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_loop
    lsl	r1, r4, #16
    movs	r0, #1
    bl	SetDuelScreenState
.L_skip_4:
    ldr	r2, =UnkRam_020214E0
    ldr	r0, =UnkRam_02021DED - UnkRam_020214E0
    add	r2, r2, r0
    ldrb	r3, [r2, #0]
    lsl	r1, r3, #25
    lsr	r1, r1, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    movs	r0, #128
    neg	r0, r0
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #0]
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
