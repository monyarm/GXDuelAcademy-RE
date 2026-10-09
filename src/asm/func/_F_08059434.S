.file "_F_08059434.S"
.thumb
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    ldr	r2, =EffectContext
    ldr	r0, =0x000007CC
    add	r1, r2, r0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r1, =0x00000545
    add	r0, r2, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #1
    bhi	.L_skip_2
.L_skip:
    cmp	r3, #0
    beq	.L_skip_3
    movs	r1, #192
    lsl	r1, r1, #2
    add	r0, r2, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_3
.L_skip_2:
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #0
.L_return:
    bx	lr
