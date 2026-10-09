.file "_F_08059B64.S"
.thumb
    push	{r4, lr}
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    ldr	r0, =EffectContext
    ldr	r1, =0x000007BC
    add	r4, r0, r1
    ldr	r0, [r4, #0]
    movs	r1, #255
    lsl	r1, r1, #10
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    add	r0, r2, #0
    bl	F_08058E28
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_2
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_2:
    ldr	r0, [r4, #0]
    ldr	r1, =0xFFFC03FF
    and	r0, r1
    str	r0, [r4, #0]
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
