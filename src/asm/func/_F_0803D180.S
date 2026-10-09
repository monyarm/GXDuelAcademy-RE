.file "_F_0803D180.S"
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
    movs	r1, #50
    cmp	r0, #0
    bne	.L_skip_2
    ldr	r1, =0x00008032
.L_skip_2:
    add	r0, r1, #0
    movs	r1, #1
    movs	r2, #0
    bl	DrawDialogueNumber
.L_skip:
    movs	r0, #0
    pop	{r1}
    bx	r1
    .ltorg
