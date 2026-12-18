.file "_F_080002DC.S"
.thumb
F_080002DC:
    ldr	r0, =SysState
    movs	r1, #236
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    cmp	r1, #0
    beq	.L_return
    movs	r0, #1
    ldrh	r2, [r1, #12]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip
    ldrb	r1, [r1, #2]
    lsl	r1, r1, #5
    ldr	r0, =PLTT + 0x6
    add	r1, r1, r0
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldrb	r1, [r1, #2]
    lsl	r0, r1, #5
    ldr	r2, =OBJ_PLTT + 0x6
    add	r1, r0, r2
.L_skip_2:
    ldrh	r3, [r1, #0]
    movs	r2, #1
.L_loop:
    ldrh	r0, [r1, #2]
    strh	r0, [r1, #0]
    add	r1, #2
    add	r2, #1
    cmp	r2, #2
    bls	.L_loop
    strh	r3, [r1, #0]
.L_return:
    bx	lr
    .ltorg
