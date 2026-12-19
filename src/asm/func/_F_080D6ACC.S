.file "_F_080D6ACC.S"
.thumb
F_080D6ACC:
    push	{r4, r5, r6, lr}
    movs	r5, #0
    ldr	r1, =ScreenWork
    ldrb	r2, [r1, #8]
    lsr	r0, r2, #4
    cmp	r5, r0
    bgt	.L_skip
    movs	r4, #128
    movs	r6, #142
    lsl	r6, r6, #15
.L_loop:
    ldrb	r3, [r1, #8]
    lsl	r0, r3, #28
    lsr	r0, r0, #28
    cmp	r5, r0
    bne	.L_skip_2
    add	r0, r4, #0
    orr	r0, r6
    add	r1, r5, r1
    ldrb	r1, [r1, #0]
    lsl	r2, r1, #1
    add	r2, #128
    movs	r3, #232
    lsl	r3, r3, #7
    add	r1, r3, #0
    orr	r2, r1
    movs	r1, #64
    bl	AddOamEntry
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    add	r0, r4, #0
    orr	r0, r6
    add	r1, r5, r1
    ldrb	r1, [r1, #0]
    lsl	r2, r1, #1
    add	r2, #128
    movs	r3, #200
    lsl	r3, r3, #7
    add	r1, r3, #0
    orr	r2, r1
    movs	r1, #64
    bl	AddOamEntry
.L_skip_3:
    add	r4, #12
    add	r5, #1
    ldr	r1, =ScreenWork
    ldrb	r2, [r1, #8]
    lsr	r0, r2, #4
    cmp	r5, r0
    ble	.L_loop
.L_skip:
    cmp	r5, #7
    bgt	.L_return
    lsl	r0, r5, #1
    add	r0, r0, r5
    lsl	r0, r0, #2
    add	r4, r0, #0
    add	r4, #128
    movs	r6, #142
    lsl	r6, r6, #15
.L_loop_2:
    add	r0, r4, #0
    orr	r0, r6
    movs	r1, #64
    movs	r2, #169
    lsl	r2, r2, #7
    bl	AddOamEntry
    add	r4, #12
    add	r5, #1
    cmp	r5, #7
    ble	.L_loop_2
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
