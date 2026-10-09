.file "_F_0803C458.S"
.thumb
    push	{lr}
    add	r1, r0, #0
    movs	r0, #1
    ldrb	r2, [r1, #0]
    and	r0, r2
    movs	r2, #59
    cmp	r0, #0
    beq	.L_skip
    ldr	r2, =0x0000803B
.L_skip:
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #23
    lsr	r1, r1, #24
    add	r0, r2, #0
    movs	r2, #14
    bl	DrawDialogueNumber
    movs	r0, #0
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
