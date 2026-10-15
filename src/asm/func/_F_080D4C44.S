.file "_F_080D4C44.S"
.thumb
    push	{r4, r5, r6, lr}
    add	r6, r0, #0
    lsl	r6, r6, #16
    lsr	r6, r6, #16
    ldr	r1, =TextState
    movs	r0, #2
    ldrb	r2, [r1, #8]
    orr	r0, r2
    strb	r0, [r1, #8]
    movs	r0, #29
    movs	r1, #2
    movs	r2, #1
    movs	r3, #12
    bl	F_080DF004
    ldr	r5, =str_there_are_no_cards
    add	r0, r5, #0
    bl	F_080DE72C
    movs	r4, #168
    sub	r4, r4, r0
    lsr	r0, r4, #31
    add	r4, r4, r0
    asr	r4, r4, #1
    add	r4, #65
    ldr	r2, =0x00002001
    add	r0, r4, #0
    movs	r1, #3
    add	r3, r5, #0
    bl	F_080E03B8
    add	r0, r4, #0
    movs	r1, #3
    movs	r2, #15
    add	r3, r5, #0
    bl	F_080E03B8
    cmp	r6, #1
    bne	.L_skip
    ldr	r0, =VRAM + 0xE240
    movs	r1, #0
    bl	F_080E0A84
    bl	F_080B2D54
    b	.L_return
    .ltorg
.L_skip:
    ldr	r0, =VRAM + 0xB6C0
    movs	r1, #0
    bl	F_080E0A84
    bl	F_080B2BC0
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
