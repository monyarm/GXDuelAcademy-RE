.file "_F_080A2F80.S"
.thumb
    push	{lr}
    movs	r0, #61
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip
    movs	r0, #6
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_2
    bl	F_080E5740
    ldr	r1, =0x0000FFFF
    and	r1, r0
    add	r0, r1, #0
    movs	r1, #3
    bl	BiosMod
    cmp	r0, #0
    bne	.L_skip_3
    movs	r0, #6
    bl	F_080E6A4C
    b	.L_skip_2
    .ltorg
.L_skip_3:
    movs	r0, #6
    bl	F_080E6A78
.L_skip_2:
    movs	r0, #61
    bl	F_080E6A78
.L_skip:
    movs	r0, #1
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
