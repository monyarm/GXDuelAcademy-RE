.file "_F_080C8A2C.S"
.thumb
    push	{r4, r5, r6, lr}
    bl	F_080E6B7C
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    movs	r5, #0
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =0x00005E44
    add	r4, r0, r1
.L_loop:
    add	r0, r5, #0
    bl	F_0807A050
    cmp	r0, r6
    bgt	.L_skip
    movs	r0, #1
    ldrb	r1, [r4, #0]
    orr	r0, r1
    strb	r0, [r4, #0]
.L_skip:
    add	r4, #4
    add	r5, #1
    cmp	r5, #99
    ble	.L_loop
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
