.file "_F_080D6110.S"
.thumb
F_080D6110:
    push	{r4, lr}
    ldr	r0, =ScreenWork
    ldrb	r1, [r0, #16]
    movs	r0, #16
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    bl	F_080D6010
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #32
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    bl	F_080D5EE0
    b	.L_skip_3
.L_skip_2:
    bl	F_080D5DF8
.L_skip_3:
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    bl	F_080D638C
    bl	F_080D6E3C
    cmp	r4, #0
    beq	.L_skip_4
    ldr	r1, =ScreenWork
    movs	r0, #127
    ldrb	r2, [r1, #16]
    and	r0, r2
    strb	r0, [r1, #16]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000F7FF
    and	r0, r1
    strh	r0, [r2, #0]
.L_skip_4:
    add	r0, r4, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
