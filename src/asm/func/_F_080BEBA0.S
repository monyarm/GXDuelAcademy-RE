.file "_F_080BEBA0.S"
.thumb
F_080BEBA0:
    push	{r4, r5, r6, lr}
    ldr	r5, =VRAM + 0xE2
    ldr	r1, =ScreenWork
    ldrh	r2, [r1, #44]
    lsl	r0, r2, #1
    add	r0, r0, r2
    lsl	r0, r0, #18
    lsr	r0, r0, #16
    movs	r1, #0
.L_loop_2:
    add	r6, r1, #1
    movs	r4, #11
.L_loop:
    movs	r1, #216
    bl	FastModulo
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r1, r0, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r2, #223
    lsl	r2, r2, #1
    add	r1, r1, r2
    strh	r1, [r5, #0]
    add	r5, #2
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop
    add	r5, #40
    add	r1, r6, #0
    cmp	r1, #15
    ble	.L_loop_2
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
