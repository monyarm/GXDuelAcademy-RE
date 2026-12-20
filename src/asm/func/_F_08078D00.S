.file "_F_08078D00.S"
.thumb
F_08078D00:
    push	{r4, lr}
    movs	r4, #0
    ldr	r1, =DuelState
    ldrh	r2, [r1, #24]
    lsl	r0, r2, #23
    lsr	r0, r0, #28
    add	r2, r1, #0
    cmp	r0, #7
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldrb	r3, [r2, #27]
    lsr	r1, r3, #2
    movs	r0, #1
    ldrb	r3, [r2, #28]
    and	r0, r3
    lsl	r0, r0, #6
    orr	r0, r1
    cmp	r0, #5
    beq	.L_skip_3
    cmp	r0, #5
    bgt	.L_skip_4
    cmp	r0, #0
    beq	.L_skip_5
    b	.L_skip_6
    .ltorg
.L_skip_4:
    cmp	r0, #10
    beq	.L_skip_3
    cmp	r0, #15
    beq	.L_skip_7
    b	.L_skip_6
.L_skip_3:
    ldr	r3, =Duelist
    ldr	r0, [r2, #28]
    lsl	r4, r0, #15
    lsr	r1, r4, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    blt	.L_skip_8
    lsr	r1, r4, #24
    movs	r0, #58
    bl	QueueActionParam
    .hword 0xE062   @ b.n	0x8078e3c
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    lsr	r0, r4, #24
    movs	r1, #32
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    movs	r4, #2
    cmp	r0, #0
    beq	.L_skip_6
    movs	r4, #6
    b	.L_skip_10
.L_skip_5:
    movs	r4, #3
    b	.L_skip_10
.L_skip_7:
    movs	r4, #1
.L_skip_6:
    cmp	r4, #0
    beq	.L_skip_2
.L_skip_10:
    ldr	r3, =EffectContext
    ldr	r0, =0x000007BF
    add	r1, r3, r0
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_11
    ldr	r0, =0x0000F056
    ldr	r1, =DuelState
    ldr	r1, [r1, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    bl	QueueDuelCommandOneArg
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    ldr	r1, =UnkRam_0202048C - EffectContext
    add	r0, r3, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #26
    lsl	r0, r0, #25
    lsl	r1, r4, #21
    orr	r0, r1
    ldr	r1, =DuelState
    ldr	r1, [r1, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    orr	r0, r1
    movs	r4, #242
    lsl	r4, r4, #3
    add	r2, r3, r4
    add	r4, #2
    add	r1, r3, r4
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #16
    ldrh	r2, [r2, #0]
    orr	r1, r2
    bl	TriggerCardEffectEventAtLocation
.L_skip_12:
    ldr	r2, =Duelist
    ldr	r0, =0x00005669
    add	r1, r2, r0
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    ldr	r4, =0x00005668
    add	r2, r2, r4
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFFE01FF
    and	r0, r1
    str	r0, [r2, #0]
    .hword 0xE00E   @ b.n	0x8078e3c
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    .hword 0xF7FF
    .hword 0xFC26, 0xBC10   @ stc2	12, cr11, [r6], #-64	@ 0xffffffc0
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
