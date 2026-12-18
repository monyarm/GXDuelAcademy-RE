.file "_F_080A562C.S"
.thumb
F_080A562C:
    push	{r4, r5, lr}
    sub	sp, #4
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r4, [r0, #0]
    movs	r5, #0
    ldrh	r0, [r4, #28]
    cmp	r0, #0
    beq	.L_skip
.L_loop:
    ldrh	r1, [r4, #28]
    movs	r2, #168
    lsl	r2, r2, #3
    add	r0, r4, r2
    ldr	r0, [r0, #0]
    str	r0, [sp, #0]
    movs	r0, #0
    movs	r2, #1
    movs	r3, #0
    bl	F_08001518
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    cmp	r5, #0
    beq	.L_loop
.L_skip:
    ldr	r1, =0x004C00D0
    movs	r0, #0
    bl	F_08002024
    movs	r0, #0
    movs	r1, #2
    bl	F_08001A08
    add	r0, r5, #0
    add	sp, #4
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
