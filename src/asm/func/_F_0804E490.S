.file "_F_0804E490.S"
.thumb
    push	{r4, lr}
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r1, [r4, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #15
    ldrb	r3, [r4, #8]
    and	r0, r3
    cmp	r0, #1
    bne	.L_skip_2
    ldrb	r1, [r4, #9]
    add	r0, r4, #0
    bl	F_0802CB88
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrb	r1, [r4, #9]
    ldrh	r3, [r4, #0]
    lsl	r2, r3, #23
    lsr	r2, r2, #24
    bl	F_080184C0
.L_skip_2:
    ldrh	r4, [r4, #0]
    lsl	r0, r4, #23
    lsr	r0, r0, #24
    bl	F_08018850
.L_skip:
    movs	r0, #0
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, lr}
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r2, [r4, #2]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_3
    add	r0, r4, #0
    bl	F_08037B28
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_3
    movs	r0, #1
    ldrb	r4, [r4, #0]
    and	r0, r4
    movs	r2, #54
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r2, =0x00008036
.L_skip_4:
    ldr	r1, =0x000018CD
    add	r0, r2, #0
    movs	r2, #1
    bl	DrawDialogueNumber
.L_skip_3:
    movs	r0, #0
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
