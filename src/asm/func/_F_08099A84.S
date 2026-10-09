.file "_F_08099A84.S"
.thumb
    push	{r4, r5, r6, lr}
    movs	r5, #0
.L_loop_2:
    movs	r4, #0
    add	r6, r5, #1
.L_loop:
    add	r0, r5, #0
    add	r1, r4, #0
    bl	F_0800A10C
    add	r4, #1
    cmp	r4, #14
    ble	.L_loop
    add	r5, r6, #0
    cmp	r5, #1
    ble	.L_loop_2
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x00009FFF
    and	r0, r1
    strh	r0, [r2, #0]
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
