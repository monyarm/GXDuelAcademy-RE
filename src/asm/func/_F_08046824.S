.file "_F_08046824.S"
.thumb
    push	{r4, lr}
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r1, [r4, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #2
    bl	F_0801B28C
    movs	r0, #1
    ldrb	r4, [r4, #0]
    and	r0, r4
    movs	r1, #45
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r1, =0x0000802D
.L_skip_2:
    add	r0, r1, #0
    movs	r1, #1
    movs	r2, #2
    bl	DrawDialogueNumber
.L_skip:
    movs	r0, #0
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
