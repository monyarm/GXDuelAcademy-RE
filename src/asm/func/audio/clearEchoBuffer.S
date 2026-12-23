.file "clearEchoBuffer.S"
.thumb
ClearEchoBuffer:
    push	{r4, r5, r6, lr}
    sub	sp, #4
.L_F_080F1B04:
    ldr	r2, .L_pool
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r2
    ldr	r1, [r1, #0]
    cmp	r1, #0
    beq	.L_skip
    movs	r4, #0
    ldr	r3, .L_F_080F1B54
    movs	r6, #0
    ldr	r5, .L_pool_2
.L_loop_2:
    str	r6, [sp, #0]
    mov	r0, sp
    str	r0, [r3, #0]
    str	r1, [r3, #4]
    str	r5, [r3, #8]
    ldr	r0, [r3, #8]
.L_F_080F1B28:
    ldr	r0, [r3, #8]
    movs	r2, #128
    lsl	r2, r2, #24
    add	r4, #1
    cmp	r0, #0
    bge	.L_skip_2
.L_loop:
    ldr	r0, [r3, #8]
    and	r0, r2
    cmp	r0, #0
    bne	.L_loop
.L_skip_2:
    movs	r0, #128
    lsl	r0, r0, #3
.L_F_080F1B40:
    add	r1, r1, r0
    cmp	r4, #7
.L_F_080F1B44:
    ble	.L_loop_2
.L_skip:
    add	sp, #4
.L_F_080F1B48:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool:
    .word EchoUnits
.L_F_080F1B54:
    .word 0x040000D4
.L_pool_2:
    .word 0x81000200
