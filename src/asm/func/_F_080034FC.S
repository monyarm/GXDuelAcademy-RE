.file "_F_080034FC.S"
.thumb
F_080034FC:
    push	{r4, r5, r6, r7, lr}
    add	r3, r0, #0
    cmp	r3, #0
    bge	.L_skip
    add	r0, r3, #7
.L_skip:
    asr	r2, r0, #3
    lsl	r0, r2, #3
    sub	r0, r3, r0
    movs	r1, #16
    sub	r6, r1, r0
    lsl	r5, r2, #4
    add	r5, #2
    cmp	r6, #143
    bgt	.L_return
    ldr	r7, =0x00004040
.L_loop:
    lsl	r4, r6, #16
    movs	r0, #112
    orr	r0, r4
    movs	r1, #128
    lsl	r1, r1, #4
    add	r2, r5, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    add	r1, r7, #0
    bl	AddOamEntry
    movs	r0, #144
    orr	r0, r4
    ldr	r1, =0x00000804
    add	r2, r5, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    add	r1, r7, #0
    bl	AddOamEntry
    movs	r0, #176
    orr	r0, r4
    ldr	r1, =0x00000808
    add	r2, r5, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    add	r1, r7, #0
    bl	AddOamEntry
    movs	r0, #208
    orr	r4, r0
    ldr	r0, =0x0000080C
    add	r2, r5, r0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    add	r0, r4, #0
    add	r1, r7, #0
    bl	AddOamEntry
    add	r6, #8
    add	r5, #16
    cmp	r6, #143
    ble	.L_loop
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
