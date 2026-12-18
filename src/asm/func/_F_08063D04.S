.file "_F_08063D04.S"
.thumb
F_08063D04:
    push	{r4, r5, lr}
    add	r2, r0, #0
    ldr	r3, =D_097DFED8
    ldr	r4, =PlayerDuelData
    ldr	r0, =0x00005630
    add	r5, r4, r0
    ldr	r0, [r5, #0]
    lsl	r1, r0, #9
    lsr	r0, r1, #24
    lsl	r0, r0, #2
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    lsr	r0, r1, #24
    lsl	r0, r0, #2
    add	r0, r0, r3
    ldr	r1, [r0, #0]
    add	r0, r2, #0
    bl	CallFunctionBxR1
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r2, =0x00005632
    add	r1, r4, r2
    ldr	r0, =0xFFFF807F
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    ldr	r2, [r5, #0]
    lsl	r0, r2, #9
    lsr	r0, r0, #24
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #15
    ldr	r4, =0xFF807FFF
    add	r3, r4, #0
    and	r3, r2
    orr	r3, r0
    str	r3, [r5, #0]
    ldr	r1, =UnkRam_02020C20
    movs	r0, #16
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    lsl	r0, r3, #9
    lsr	r0, r0, #24
    cmp	r0, #6
    bhi	.L_skip_2
    add	r0, r4, #0
    and	r0, r3
    movs	r1, #224
    lsl	r1, r1, #10
    orr	r0, r1
    str	r0, [r5, #0]
.L_skip_2:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip:
    ldr	r0, =0x0000562E
    add	r1, r4, r0
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    movs	r1, #25
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r1, =0x00008019
.L_skip_3:
    add	r0, r1, #0
    bl	F_080220D4
    movs	r0, #1
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
