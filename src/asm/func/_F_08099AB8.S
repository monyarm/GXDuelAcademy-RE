.file "_F_08099AB8.S"
.thumb
F_08099AB8:
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    ldr	r6, =DuelFieldState
    ldr	r5, [r6, #0]
    lsl	r3, r5, #15
    lsr	r0, r3, #24
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r0, #2
    beq	.L_skip_5
    cmp	r0, #3
    beq	.L_skip_6
    b	.L_skip_4
.L_skip_3:
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000F9FF
    and	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #1
    ldrh	r1, [r6, #4]
    orr	r0, r1
    strh	r0, [r6, #4]
    lsr	r1, r3, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =~DuelFieldState_unk_0_9_MASK
    and	r0, r5
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    lsr	r0, r3, #24
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #9
    ldr	r1, =~DuelFieldState_unk_0_9_MASK
    and	r1, r5
    orr	r1, r0
    str	r1, [r6, #0]
    b	.L_skip_4
    .ltorg
.L_skip_5:
    ldr	r0, [pc, #88]
    movs	r2, #242
    lsl	r2, r2, #1
    add	r0, r0, r2
    movs	r1, #0
    str	r1, [r0, #0]
    ldr	r0, =REG_BG1VOFS
    strh	r1, [r0, #0]
    add	r0, #4
    strh	r1, [r0, #0]
    cmp	r4, #2
    bls	.L_skip_8
    movs	r4, #0
.L_skip_8:
    movs	r0, #3
    add	r1, r4, #0
    and	r1, r0
    lsl	r1, r1, #1
    movs	r0, #7
    neg	r0, r0
    ldrb	r3, [r6, #3]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r6, #3]
    ldr	r2, =BaseMemoryAddr
    lsl	r1, r4, #6
    movs	r0, #63
    ldrb	r3, [r2, #1]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #1]
    bl	F_08099340
    bl	F_08099A84
    ldr	r2, [r6, #0]
    lsl	r1, r2, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =~DuelFieldState_unk_0_9_MASK
    and	r0, r2
.L_skip_7:
    orr	r0, r1
    str	r0, [r6, #0]
    b	.L_skip_4
    lsl	r0, r0, #1
    lsl	r0, r0, #12
    .ltorg
.L_skip_6:
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #192
    lsl	r3, r3, #3
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r0, =0xFFFF & ~DuelFieldState_unk_4_0_MASK
    ldrh	r1, [r6, #4]
    and	r0, r1
    ldr	r1, =0x0000FF7F
    and	r0, r1
    strh	r0, [r6, #4]
    ldr	r0, =~DuelFieldState_unk_0_9_MASK
    and	r5, r0
    str	r5, [r6, #0]
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
