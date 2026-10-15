.file "_F_0801AB34.S"
.thumb
    push	{lr}
    add	r2, r0, #0
    add	r3, r1, #0
    ldr	r1, =PromptState
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_return
    movs	r0, #90
    cmp	r2, #0
    beq	.L_skip
    ldr	r0, =0x0000805A
.L_skip:
    lsl	r1, r3, #16
    lsr	r1, r1, #16
    movs	r2, #1
    bl	DrawDialogueNumber
.L_return:
    pop	{r0}
    bx	r0
    .ltorg
