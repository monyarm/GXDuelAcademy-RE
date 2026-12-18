.file "_F_080E93D8.S"
.thumb
F_080E93D8:
    push	{lr}
    ldr	r0, =ScreenWork
    ldrh	r0, [r0, #2]
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #4
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #1
.L_skip_2:
    bl	F_080E25BC
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    cmp	r3, #1
    bne	.L_skip_3
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000F0FF
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, =ScreenWork
    ldrh	r0, [r1, #2]
    cmp	r0, #0
    bne	.L_skip_3
    strh	r3, [r1, #2]
    ldr	r0, =SysState
    movs	r2, #249
    lsl	r2, r2, #1
    add	r1, r0, r2
    ldr	r0, =0xFFFFC03F
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
.L_skip_3:
    add	r0, r3, #0
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
