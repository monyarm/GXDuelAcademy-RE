.file "_F_08006014.S"
.thumb
F_08006014:
    push	{lr}
    ldr	r1, =SysState
    ldr	r0, =0x00000226
    add	r1, r1, r0
    movs	r0, #128
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    bl	F_0800BC70
    b	.L_skip_2
    .ltorg
.L_skip:
    bl	F_08009EB0
.L_skip_2:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    pop	{r1}
    bx	r1
