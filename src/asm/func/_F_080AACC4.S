.file "_F_080AACC4.S"
.thumb
F_080AACC4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    mov	r8, r2
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    lsl	r1, r1, #16
    lsr	r5, r1, #16
    lsl	r3, r3, #16
    lsr	r7, r3, #16
    lsl	r0, r7, #2
    add	r4, r2, r0
    ldr	r2, [r4, #0]
    lsl	r0, r2, #13
    lsr	r0, r0, #24
    cmp	r0, #2
    bgt	.L_skip
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #11
    ldr	r1, =0xFFF807FF
    and	r1, r2
    orr	r1, r0
    str	r1, [r4, #0]
    cmp	r5, #0
    beq	.L_skip_2
    lsl	r0, r1, #21
    lsr	r0, r0, #21
    bl	IsFusionMonster
    cmp	r0, #0
    bne	.L_skip_2
    ldr	r0, [r4, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #30
    add	r0, #1
    movs	r1, #3
    and	r0, r1
    lsl	r0, r0, #3
    movs	r1, #25
    neg	r1, r1
    ldrb	r2, [r4, #2]
    and	r1, r2
    orr	r1, r0
    strb	r1, [r4, #2]
.L_skip_2:
    cmp	r6, #0
    beq	.L_skip_3
    ldr	r3, [r4, #0]
    lsl	r0, r3, #13
    lsr	r2, r0, #24
    ldr	r1, =CardListScreen
    ldr	r4, =CardListScreen_unk_180C_0
    add	r0, r1, r4
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #23
    lsr	r0, r0, #28
    cmp	r0, #1
    beq	.L_skip_4
    cmp	r0, #2
    beq	.L_skip_5
    b	.L_skip_6
    .ltorg
.L_skip_4:
    lsl	r0, r3, #11
    lsr	r0, r0, #30
    sub	r0, r2, r0
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    b	.L_skip_6
.L_skip_5:
    lsl	r0, r3, #11
    lsr	r2, r0, #30
.L_skip_6:
    cmp	r2, #1
    bne	.L_skip_3
    ldr	r2, =CardListScreen_unk_180C_0
    add	r0, r1, r2
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #28
    mov	r0, r8
    add	r2, r7, #0
    bl	F_080AA8DC
.L_skip_3:
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
