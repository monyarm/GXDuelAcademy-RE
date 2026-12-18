.file "_F_080A4160.S"
.thumb
F_080A4160:
    push	{r4, r5, lr}
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r4, [r0, #0]
    ldr	r0, =VRAM + 0x7800
    movs	r3, #128
    lsl	r3, r3, #19
    ldrh	r2, [r3, #0]
    ldr	r1, =0x0000FBFF
    and	r1, r2
    strh	r1, [r3, #0]
    movs	r1, #128
    lsl	r1, r1, #4
    bl	CallsFastClearMemory
    movs	r5, #0
    ldr	r0, =0x000004D4
    add	r4, r4, r0
.L_loop:
    ldmia	r4!, {r0}
    bl	F_080A8164
    add	r5, #1
    cmp	r5, #1
    bls	.L_loop
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
