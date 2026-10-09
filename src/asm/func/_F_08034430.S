.file "_F_08034430.S"
.thumb
    push	{lr}
    add	r1, r0, #0
    ldrb	r2, [r1, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldrh	r1, [r1, #0]
    lsl	r3, r1, #23
    lsr	r3, r3, #24
    movs	r1, #255
    movs	r2, #3
    bl	F_08010FA4
    cmp	r0, #1
    bgt	.L_skip
    movs	r0, #0
    b	.L_return
.L_skip:
    movs	r0, #1
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000
    ldr	r2, =PlayerDuelData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    ldr	r1, =0x00002B08
    mul	r0, r1
    add	r0, r0, r2
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r0, #2
    bls	.L_skip_2
    movs	r0, #1
    b	.L_return_2
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_return_2:
    bx	lr
    ldr	r2, =PlayerDuelData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    ldr	r1, =0x00002B08
    mul	r1, r0
    add	r1, r1, r2
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #1
    bls	.L_skip_3
    movs	r0, #1
    b	.L_return_3
    .ltorg
.L_skip_3:
    movs	r0, #0
.L_return_3:
    bx	lr
