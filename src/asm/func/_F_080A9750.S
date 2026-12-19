.file "_F_080A9750.S"
.thumb
F_080A9750:
    push	{lr}
    ldr	r2, =ScreenWork
    ldrb	r0, [r2, #2]
    lsl	r1, r0, #24
    lsr	r0, r1, #28
    cmp	r0, #7
    bhi	.L_return
    add	r1, r0, #0
    lsl	r1, r1, #3
    add	r1, #88
    add	r0, r2, #0
    add	r0, #24
    movs	r2, #192
    lsl	r2, r2, #12
    orr	r1, r2
    movs	r2, #0
    movs	r3, #2
    bl	ObjAnimeDraw
.L_return:
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
