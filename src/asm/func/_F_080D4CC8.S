.file "_F_080D4CC8.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    movs	r7, #0
    cmp	r4, #47
    bls	.L_skip
    ldr	r5, =str_all_packs
    b	.L_skip_2
    .ltorg
.L_skip:
    add	r0, r4, #0
    bl	F_080BDC30
    add	r5, r0, #0
    cmp	r4, #47
    beq	.L_skip_2
    movs	r7, #1
.L_skip_2:
    ldr	r1, =TextState
    movs	r0, #2
    ldrb	r2, [r1, #8]
    orr	r0, r2
    strb	r0, [r1, #8]
    movs	r0, #32
    movs	r1, #2
    bl	F_080DEE70
    ldr	r6, =0x0000200F
    movs	r0, #10
    movs	r1, #2
    add	r2, r6, #0
    add	r3, r5, #0
    bl	F_080E03B8
    movs	r0, #10
    movs	r1, #2
    movs	r2, #1
    add	r3, r5, #0
    bl	F_080E03B8
    cmp	r7, #0
    beq	.L_skip_3
    ldr	r4, =str_comp
    add	r0, r4, #0
    bl	F_080DE72C
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r5, #204
    sub	r5, r5, r0
    add	r0, r5, #0
    movs	r1, #2
    add	r2, r6, #0
    add	r3, r4, #0
    bl	F_080E03B8
    add	r0, r5, #0
    movs	r1, #2
    movs	r2, #1
    add	r3, r4, #0
    bl	F_080E03B8
.L_skip_3:
    ldr	r0, =VRAM + 0x80C0
    movs	r1, #0
    bl	F_080E0A84
    ldr	r2, =CardListScreen + 0x800
    movs	r1, #6
    movs	r0, #63
.L_loop:
    strh	r1, [r2, #0]
    add	r1, #1
    add	r2, #2
    sub	r0, #1
    cmp	r0, #0
    bge	.L_loop
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
