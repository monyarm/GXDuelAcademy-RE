.file "_F_0801A5BC.S"
.thumb
    push	{r4, lr}
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    movs	r1, #75
    cmp	r0, #0
    beq	.L_skip
    ldr	r1, =0x0000804B
.L_skip:
    add	r0, r1, #0
    add	r1, r4, #0
    bl	DrawDialogueText
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
    push	{lr}
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r2, #76
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r2, =0x0000804C
.L_skip_2:
    add	r0, r2, #0
    bl	F_08022084
    pop	{r0}
    bx	r0
    .ltorg
