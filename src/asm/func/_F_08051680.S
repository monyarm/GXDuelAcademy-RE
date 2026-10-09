.file "_F_08051680.S"
.thumb
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    add	r6, r1, #0
    movs	r5, #1
    add	r0, r5, #0
    ldrb	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #1
    bl	F_080E6D88
.L_skip:
    add	r0, r5, #0
    ldrb	r1, [r4, #0]
    and	r0, r1
    movs	r2, #1
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r2, =0x00008001
.L_skip_2:
    lsl	r1, r6, #16
    lsr	r1, r1, #16
    add	r0, r2, #0
    movs	r2, #1
    bl	DrawDialogueNumber
    lsl	r1, r6, #24
    lsr	r1, r1, #24
    add	r0, r4, #0
    bl	F_08051650
    movs	r0, #1
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .ltorg
