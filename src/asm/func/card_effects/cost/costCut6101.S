.file "costCut6101.S"
.thumb
CostCut6101:
@ used only by cut card 6101 (Dark Mimic LV1); names from the Konami card id (YGOPRODeck)
    push	{lr}
    add	r2, r0, #0
    ldr	r0, [r2, #0]
    ldr	r1, =0x0007FE00
    and	r0, r1
    movs	r1, #140
    lsl	r1, r1, #7
    cmp	r0, r1
    bne	.L_skip
    ldrb	r1, [r2, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r2, [r2, #0]
    lsl	r2, r2, #23
    lsr	r1, r2, #24
    add	r2, r1, #0
    bl	F_08018518
.L_skip:
    movs	r0, #1
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
