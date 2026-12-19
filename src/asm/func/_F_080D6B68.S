.file "_F_080D6B68.S"
.thumb
F_080D6B68:
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #16
    movs	r4, #0
    lsr	r5, r0, #4
    movs	r1, #128
    lsl	r1, r1, #3
    add	r0, r1, #0
    orr	r5, r0
    movs	r6, #128
.L_loop:
    movs	r0, #142
    lsl	r0, r0, #15
    orr	r0, r6
    ldr	r1, =ScreenWork
    add	r1, r4, r1
    ldrb	r1, [r1, #0]
    lsl	r2, r1, #1
    add	r2, #128
    orr	r2, r5
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #64
    bl	AddOamEntry
    add	r6, #12
    add	r4, #1
    cmp	r4, #7
    ble	.L_loop
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
