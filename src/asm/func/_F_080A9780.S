.file "_F_080A9780.S"
.thumb
F_080A9780:
    push	{r4, lr}
    ldr	r3, =ScreenWork
    ldrb	r4, [r3, #2]
    lsl	r0, r4, #28
    lsr	r0, r0, #28
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #3
    beq	.L_skip_2
    b	.L_skip_3
    .ltorg
.L_skip:
    ldrb	r1, [r3, #20]
    lsl	r0, r1, #26
    lsr	r0, r0, #7
    movs	r4, #128
    lsl	r4, r4, #13
    add	r0, r0, r4
    lsr	r2, r0, #16
    ldrh	r3, [r3, #20]
    lsl	r0, r3, #22
    lsr	r0, r0, #28
    lsl	r0, r0, #20
    movs	r1, #192
    lsl	r1, r1, #14
    add	r0, r0, r1
    lsr	r1, r0, #16
    b	.L_skip_3
.L_skip_2:
    ldrb	r3, [r3, #0]
    lsl	r0, r3, #28
    lsr	r0, r0, #30
    sub	r0, #1
    lsl	r0, r0, #21
    movs	r4, #160
    lsl	r4, r4, #16
    add	r0, r0, r4
    lsr	r2, r0, #16
    movs	r1, #121
.L_skip_3:
    ldr	r0, =ScreenWork + 0x2C
    lsl	r1, r1, #16
    orr	r2, r1
    add	r1, r2, #0
    movs	r2, #0
    movs	r3, #3
    bl	ObjAnimeDraw
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
