.file "_F_08048F80.S"
.thumb
    push	{lr}
    add	r1, r0, #0
    movs	r0, #8
    ldrb	r2, [r1, #2]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    movs	r2, #54
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r2, =0x00008036
.L_skip_2:
    ldr	r1, =0x0000169C
    add	r0, r2, #0
    movs	r2, #1
    bl	DrawDialogueNumber
.L_skip:
    movs	r0, #0
    pop	{r1}
    bx	r1
    .ltorg
