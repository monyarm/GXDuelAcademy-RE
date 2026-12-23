.file "_F_080EB064.S"
.thumb
F_080EB064:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r6, r0, #0
    movs	r7, #0
    ldr	r5, =TimedDuelScreen
    cmp	r6, #0
    bne	.L_skip
    movs	r0, #60
    ldrh	r1, [r5, #30]
    sub	r0, r0, r1
    lsl	r0, r0, #16
    lsr	r7, r0, #16
.L_skip:
    add	r4, r5, #0
    ldrb	r1, [r4, #22]
    lsr	r0, r1, #4
    ldrb	r3, [r4, #23]
    lsl	r2, r3, #28
    lsr	r2, r2, #28
    add	r0, r0, r2
    lsl	r1, r1, #28
    lsr	r1, r1, #28
    bl	__modsi3
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r0, #20
    bl	F_080EACBC
    ldrb	r1, [r4, #22]
    lsr	r0, r1, #4
    ldrb	r3, [r4, #23]
    lsl	r2, r3, #28
    lsr	r2, r2, #28
    add	r0, r0, r2
    lsl	r1, r1, #28
    lsr	r1, r1, #28
    bl	__modsi3
    add	r2, r0, #0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r0, #0
    movs	r1, #20
    bl	F_080EA814
    cmp	r6, #0
    beq	.L_skip_2
    ldr	r0, =SysState
    movs	r1, #254
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsr	r2, r0, #2
    movs	r0, #5
    movs	r1, #15
    bl	PulsePaletteColor
    ldrb	r3, [r4, #23]
    lsr	r1, r3, #4
    movs	r0, #15
    ldrb	r4, [r4, #24]
    and	r0, r4
    lsl	r0, r0, #4
    orr	r0, r1
    bl	F_080EAB8C
.L_skip_2:
    ldrb	r1, [r5, #22]
    lsr	r0, r1, #4
    ldrb	r3, [r5, #23]
    lsl	r2, r3, #28
    lsr	r2, r2, #28
    add	r0, r0, r2
    lsl	r1, r1, #28
    lsr	r1, r1, #28
    bl	__modsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldrh	r5, [r5, #24]
    lsl	r1, r5, #20
    lsr	r1, r1, #24
    add	r2, r7, #0
    bl	F_080EABD0
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
