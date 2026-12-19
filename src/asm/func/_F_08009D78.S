.file "_F_08009D78.S"
.thumb
F_08009D78:
    add	r3, r0, #0
    add	r2, r1, #0
    cmp	r3, #8
    bhi	.L_skip
    cmp	r2, #3
    bhi	.L_skip
    ldr	r0, =table_17D6064
    lsl	r1, r2, #3
    add	r1, r1, r2
    add	r1, r1, r3
    lsl	r1, r1, #3
    add	r2, r0, #4
    add	r2, r1, r2
    ldr	r2, [r2, #0]
    add	r1, r1, r0
    ldr	r3, [r1, #0]
    cmp	r2, #0
    blt	.L_skip
    cmp	r3, #0
    blt	.L_skip
    cmp	r3, #10
    bgt	.L_skip
    ldr	r1, =PlayerDuelData
    movs	r0, #11
    mul	r0, r2
    add	r0, r3, r0
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r1, r1, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #255
.L_return:
    bx	lr
