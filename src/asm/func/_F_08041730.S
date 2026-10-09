.file "_F_08041730.S"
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
    movs	r1, #45
    cmp	r0, #0
    bne	.L_skip_2
    ldr	r1, =0x0000802D
.L_skip_2:
    add	r0, r1, #0
    movs	r1, #1
    movs	r2, #1
    bl	DrawDialogueNumber
.L_skip:
    movs	r0, #0
    pop	{r1}
    bx	r1
    .ltorg
    add	r1, r0, #0
    movs	r0, #8
    ldrb	r2, [r1, #2]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_3
    movs	r0, #15
    ldrb	r1, [r1, #8]
    and	r0, r1
.L_skip_3:
    movs	r0, #0
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
