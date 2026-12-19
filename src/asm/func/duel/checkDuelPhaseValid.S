.file "checkDuelPhaseValid.S"
.thumb
CheckDuelPhaseValid:
    ldr	r0, =SysState
    movs	r1, #130
    lsl	r1, r1, #2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #29
    lsr	r0, r0, #29
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #3
    bne	.L_skip_2
.L_loop:
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r1, =UnkRam_02020C88
    movs	r0, #48
    ldrb	r1, [r1, #6]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loop
.L_skip_2:
    movs	r0, #0
.L_return:
    bx	lr
    .ltorg
