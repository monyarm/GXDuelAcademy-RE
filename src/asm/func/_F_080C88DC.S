.file "_F_080C88DC.S"
.thumb
F_080C88DC:
    push	{r4, r5, lr}
    ldr	r5, =TimedDuelScreen
    ldrh	r0, [r5, #14]
    add	r1, r0, #1
    strh	r1, [r5, #14]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #59
    bhi	.L_skip
    ldrh	r2, [r5, #14]
    ldr	r3, =ScreenWork
    movs	r0, #5
    movs	r1, #5
    bl	F_080C8874
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r4, =REG_IME
    movs	r3, #0
    strh	r3, [r4, #0]
    ldr	r2, =REG_IE
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FFFD
    and	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #1
    strh	r0, [r4, #0]
    ldr	r0, =REG_BG1HOFS
    strh	r3, [r0, #0]
    add	r0, #4
    strh	r3, [r0, #0]
    movs	r0, #0
    strh	r0, [r5, #14]
    movs	r0, #1
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
