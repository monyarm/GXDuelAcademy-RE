.file "_F_080049B0.S"
.thumb
F_080049B0:
    push	{r4, lr}
    ldr	r0, =PlayerDuelData
    ldr	r1, =0x00005634
    add	r4, r0, r1
    ldr	r0, [r4, #0]
    lsl	r0, r0, #9
    lsr	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    beq	.L_skip_2
    ldr	r2, =BaseMemoryAddr
    ldr	r1, =UnkRam_0200A230
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r1, r0
    lsl	r1, r1, #7
    movs	r0, #127
    ldrb	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #15
    movs	r1, #1
    bl	F_08022084
    b	.L_skip_3
.L_skip_2:
    bl	F_08009EA0
    cmp	r0, #0
    beq	.L_skip_4
.L_skip_3:
    ldr	r2, [r4, #0]
    lsl	r1, r2, #9
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #15
    ldr	r0, =0xFF807FFF
    and	r0, r2
    orr	r0, r1
    str	r0, [r4, #0]
.L_skip_4:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
