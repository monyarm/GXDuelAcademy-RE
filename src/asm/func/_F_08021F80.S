.file "_F_08021F80.S"
.thumb
F_08021F80:
    push	{r4, lr}
    ldr	r1, =D_097D94C0
    ldr	r4, =UnkRam_02019EF0
    ldrb	r2, [r4, #0]
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    bl	CallFunctionBxR0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r2, =PlayerDuelData
    ldr	r0, =0x00005634
    add	r3, r2, r0
    ldr	r0, [r3, #0]
    ldr	r1, =0xFF807FFF
    and	r0, r1
    str	r0, [r3, #0]
    ldr	r1, =0x00005636
    add	r2, r2, r1
    ldr	r0, =0xFFFF807F
    ldrh	r1, [r2, #0]
    and	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #0
    strb	r0, [r4, #1]
    ldrb	r0, [r4, #0]
    add	r0, #1
    strb	r0, [r4, #0]
.L_skip_2:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #1
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
