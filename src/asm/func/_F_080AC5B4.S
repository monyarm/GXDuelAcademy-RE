.file "_F_080AC5B4.S"
.thumb
F_080AC5B4:
    push	{r4, lr}
    movs	r4, #0
.L_loop:
    lsl	r0, r4, #16
    lsr	r0, r0, #16
    bl	F_080AC4BC
    add	r4, #1
    cmp	r4, #7
    ble	.L_loop
    ldr	r0, =SysState
    movs	r2, #242
    lsl	r2, r2, #1
    add	r1, r0, r2
    ldr	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_return
    ldr	r0, =F_080AD820+1
    str	r0, [r1, #0]
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
