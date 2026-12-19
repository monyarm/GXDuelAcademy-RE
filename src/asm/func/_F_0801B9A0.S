.file "_F_0801B9A0.S"
.thumb
F_0801B9A0:
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r1, =PlayerDuelData
    ldr	r2, =UnkRam_0202787E - PlayerDuelData
    add	r1, r1, r2
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_2
.L_skip:
    ldr	r1, =UnkRam_02020C20
    movs	r0, #8
    ldrb	r2, [r1, #1]
    orr	r0, r2
    strb	r0, [r1, #1]
.L_skip_2:
    ldr	r1, =UnkRam_020214E0
    movs	r0, #145
    lsl	r0, r0, #4
    add	r1, r1, r0
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    bx	lr
    .ltorg
