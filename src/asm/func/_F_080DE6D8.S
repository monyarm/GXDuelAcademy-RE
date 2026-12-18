.file "_F_080DE6D8.S"
.thumb
F_080DE6D8:
    add	r2, r0, #0
    movs	r1, #0
    ldrb	r0, [r2, #0]
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =TextState
    ldrb	r0, [r0, #8]
    lsl	r3, r0, #30
.L_loop:
    add	r0, r1, #5
    lsr	r1, r3, #31
    add	r1, r0, r1
    add	r2, #1
    ldrb	r0, [r2, #0]
    cmp	r0, #0
    bne	.L_loop
.L_skip:
    add	r0, r1, #0
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
    movs	r1, #0
    add	r2, r0, #0
    ldrb	r0, [r2, #0]
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r0, =TextState
    ldrb	r0, [r0, #8]
    lsl	r3, r0, #30
.L_loop_2:
    add	r0, r1, #0
    add	r0, #10
    lsr	r1, r3, #31
    lsl	r1, r1, #1
    add	r1, r0, r1
    add	r2, #2
    ldrb	r0, [r2, #0]
    cmp	r0, #0
    bne	.L_loop_2
.L_skip_2:
    add	r0, r1, #0
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
