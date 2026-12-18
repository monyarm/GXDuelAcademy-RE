.file "_F_080A6B24.S"
.thumb
F_080A6B24:
    push	{lr}
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r2, [r0, #0]
    ldrh	r0, [r2, #12]
    lsr	r1, r0, #8
    cmp	r1, #0
    bne	.L_skip
    movs	r1, #0
    b	.L_skip_2
    .ltorg
.L_skip:
    movs	r0, #100
    ldrb	r2, [r2, #22]
    mul	r0, r2
    lsl	r0, r0, #8
    bl	BiosDiv
    add	r1, r0, #0
    ldr	r0, =0x000062FF
    cmp	r1, r0
    bhi	.L_skip_3
    movs	r0, #255
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    lsr	r0, r1, #8
    add	r1, r0, #1
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    lsr	r1, r1, #8
.L_skip_2:
    add	r0, r1, #0
    pop	{r1}
    bx	r1
