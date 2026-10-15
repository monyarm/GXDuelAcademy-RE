.file "cardDisplayRenderer.S"
.thumb
CardDisplayRenderer:
    push	{lr}
    add	r2, r0, #0
    ldr	r1, =CardListData
    ldr	r0, =0x0000E189
    add	r1, r1, r0
    movs	r0, #120
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #40
    bne	.L_skip
    add	r0, r2, #0
    bl	DuelCardDisplayCheck
    b	.L_return
    .ltorg
.L_skip:
    ldr	r0, [r2, #0]
    lsl	r0, r0, #21
    lsr	r0, r0, #21
    bl	LoadCardDisplayToVram
.L_return:
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
