.file "_F_08025CA8.S"
.thumb
F_08025CA8:
    push	{r4, lr}
    ldr	r0, =Duelist
    ldr	r1, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r4, r0, r1
    movs	r0, #1
    ldrb	r2, [r4, #0]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    bl	FadeOutMusic
.L_skip:
    ldr	r0, =DuelState
    movs	r3, #135
    lsl	r3, r3, #3
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #30
    cmp	r0, #1
    beq	.L_skip_2
    cmp	r0, #2
    beq	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #3
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    b	.L_skip_5
.L_skip_3:
    movs	r0, #2
    ldrb	r2, [r4, #0]
    orr	r0, r2
.L_skip_5:
    strb	r0, [r4, #0]
.L_skip_4:
    ldr	r2, =Duelist
    ldr	r3, =0x00005628
    add	r1, r2, r3
    movs	r0, #65
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r3, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r1, r2, r3
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r0, =UnkRam_02019EE0
    ldr	r1, =0xFFFFFE01
    ldrh	r2, [r0, #0]
    and	r1, r2
    movs	r2, #16
    orr	r1, r2
    strh	r1, [r0, #0]
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_6:
    movs	r0, #1
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
