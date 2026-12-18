.file "_F_080E94AC.S"
.thumb
F_080E94AC:
    push	{lr}
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E25BC
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip:
    ldr	r0, =SysState
    movs	r2, #249
    lsl	r2, r2, #1
    add	r1, r0, r2
    movs	r2, #255
    lsl	r2, r2, #6
    add	r0, r2, #0
    ldrh	r2, [r1, #0]
    orr	r0, r2
    strh	r0, [r1, #0]
    movs	r0, #1
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
