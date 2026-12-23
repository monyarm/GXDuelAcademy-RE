.file "_F_0806652C.S"
.thumb
F_0806652C:
    push	{r4, lr}
    ldr	r3, =Duelist
    ldr	r0, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r1, r3, r0
    movs	r0, #2
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =DuelEngine
    ldr	r1, =0x0000034F
    add	r4, r0, r1
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #29
    cmp	r0, #0
    bge	.L_skip_2
    ldr	r0, =0x00005634
    add	r2, r3, r0
    ldr	r0, [r2, #0]
    ldr	r1, =0xFF807FFF
    and	r0, r1
    movs	r1, #160
    lsl	r1, r1, #11
    orr	r0, r1
    str	r0, [r2, #0]
    ldr	r2, =0x00005636
    add	r1, r3, r2
    ldr	r0, =0xFFFF807F
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    ldr	r3, =UnkRam_02019EE0
    ldrh	r2, [r3, #0]
    lsl	r1, r2, #23
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #1
    ldr	r0, =0xFFFFFE01
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #0]
    b	.L_skip_3
    .ltorg
.L_skip_2:
    lsl	r0, r1, #27
    cmp	r0, #0
    blt	.L_skip_3
    bl	AdvanceCardEffectPipeline
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_3
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #30
    cmp	r0, #0
    bge	.L_skip_3
    movs	r0, #3
    neg	r0, r0
    and	r0, r1
    strb	r0, [r4, #0]
    b	.L_skip_4
.L_skip:
    bl	F_08021F80
    cmp	r0, #0
    beq	.L_skip_3
.L_skip_4:
    ldr	r3, =UnkRam_02019EE0
    ldrh	r2, [r3, #0]
    lsr	r0, r2, #1
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    sub	r0, #6
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #1
    ldr	r1, =0xFFFFFE01
    and	r1, r2
    orr	r1, r0
    strh	r1, [r3, #0]
    ldr	r3, =Duelist
    ldr	r0, =0x00005634
    add	r2, r3, r0
    ldr	r0, [r2, #0]
    ldr	r1, =0xFF807FFF
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r2, =0x00005636
    add	r1, r3, r2
    ldr	r0, =0xFFFF807F
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r2, =0x0000562C
    add	r1, r3, r2
    ldrh	r0, [r1, #0]
    add	r0, #1
    strh	r0, [r1, #0]
.L_skip_3:
    movs	r0, #0
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
