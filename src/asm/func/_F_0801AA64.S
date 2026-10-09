.file "_F_0801AA64.S"
.thumb
    push	{lr}
    movs	r2, #84
    cmp	r0, #0
    beq	.L_skip
    ldr	r2, =0x00008054
.L_skip:
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r0, r2, #0
    movs	r2, #1
    bl	DrawDialogueNumber
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
