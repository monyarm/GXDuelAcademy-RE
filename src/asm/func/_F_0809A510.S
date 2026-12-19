.file "_F_0809A510.S"
.thumb
F_0809A510:
    push	{r4, lr}
    ldr	r4, =DuelFieldState
    ldr	r0, [r4, #0]
    lsl	r0, r0, #15
    lsr	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    beq	.L_skip_2
    b	.L_skip_3
    .ltorg
.L_skip:
    bl	F_08099A84
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #248
    lsl	r3, r3, #5
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r2, [r4, #0]
    lsl	r1, r2, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =~DuelFieldState_unk_0_9_MASK
    and	r0, r2
    orr	r0, r1
    str	r0, [r4, #0]
    b	.L_skip_3
    .ltorg
.L_skip_2:
    ldr	r0, [pc, #28]
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E2634
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r0, [r4, #0]
    ldr	r1, =~DuelFieldState_unk_0_9_MASK
    and	r0, r1
    str	r0, [r4, #0]
    movs	r0, #1
    b	.L_return
    .hword 0x0000
    .hword 0x0000
    lsl	r0, r0, #8
    .ltorg
.L_skip_3:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
