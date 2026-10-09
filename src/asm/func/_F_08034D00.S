.file "_F_08034D00.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    add	r7, r0, #0
    ldrh	r6, [r7, #4]
    ldr	r4, =PlayerDuelData
    movs	r5, #127
    add	r0, r6, #0
    and	r0, r5
    lsl	r3, r0, #2
    add	r3, r3, r0
    lsl	r3, r3, #4
    movs	r2, #128
    add	r0, r6, #0
    and	r0, r2
    asr	r0, r0, #7
    ldr	r1, =0x00002B08
    mul	r0, r1
    add	r3, r3, r0
    add	r0, r3, r4
    mov	ip, r0
    ldr	r0, [r0, #48]
    lsl	r0, r0, #12
    lsr	r1, r0, #24
    and	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #23
    add	r0, r1, #0
    and	r5, r0
    add	r4, #40
    add	r3, r3, r4
    ldr	r3, [r3, #0]
    ldr	r0, [r7, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #26
    cmp	r0, #8
    bgt	.L_skip
    cmp	r0, #6
    blt	.L_skip
    cmp	r6, #255
    beq	.L_skip
    cmp	r5, #0
    bne	.L_skip
    ldrb	r7, [r7, #0]
    lsl	r0, r7, #31
    lsr	r0, r0, #31
    cmp	r0, r2
    beq	.L_skip
    mov	r0, ip
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip
    ldr	r0, =0x000005DB
    cmp	r3, r0
    ble	.L_skip
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    movs	r0, #0
    bx	lr
    ldr	r2, =PlayerDuelData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r1, r1, r0
    ldr	r0, =0x00002B08
    mul	r0, r1
    add	r0, r0, r2
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r0, #0
    bne	.L_skip_2
    movs	r0, #0
    b	.L_return_2
    .ltorg
.L_skip_2:
    movs	r0, #1
.L_return_2:
    bx	lr
