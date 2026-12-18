.file "_F_080B5B64.S"
.thumb
F_080B5B64:
    push	{r4, r5, r6, lr}
    add	r6, r0, #0
    add	r3, r1, #0
    lsl	r2, r2, #16
    ldr	r0, =card_number_to_id
    lsr	r2, r2, #15
    add	r2, r2, r0
    ldrh	r4, [r2, #0]
    movs	r5, #0
    lsr	r0, r3, #31
    add	r0, r3, r0
    asr	r2, r0, #1
    lsl	r0, r2, #3
    sub	r0, r0, r2
    lsl	r0, r0, #2
    add	r0, r0, r6
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r1, r0, #16
    cmp	r1, r4
    beq	.L_skip
    ldr	r0, [r6, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #16
    cmp	r0, r4
    bne	.L_skip_2
    movs	r1, #0
    b	.L_skip_3
    .ltorg
.L_skip_2:
    lsl	r0, r3, #3
    sub	r0, r0, r3
    lsl	r0, r0, #2
    add	r0, r0, r6
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #16
    cmp	r0, r4
    beq	.L_skip_4
    cmp	r5, r3
    beq	.L_skip_5
    cmp	r4, r1
    ble	.L_skip_6
    add	r5, r2, #0
.L_skip_6:
    cmp	r4, r1
    bge	.L_skip_7
    add	r3, r2, #0
.L_skip_7:
    add	r0, r5, r3
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r0, r0, #1
    cmp	r0, r2
    bne	.L_skip_8
    add	r5, r3, #0
.L_skip_8:
    add	r0, r5, r3
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r2, r0, #1
    lsl	r0, r2, #3
    sub	r0, r0, r2
    lsl	r0, r0, #2
    add	r0, r0, r6
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r1, r0, #16
    cmp	r1, r4
    beq	.L_skip
    lsl	r0, r5, #3
    sub	r0, r0, r5
    lsl	r0, r0, #2
    add	r0, r0, r6
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #16
    cmp	r0, r4
    bne	.L_skip_2
    add	r1, r5, #0
.L_loop:
    cmp	r1, #0
    bge	.L_skip_3
.L_skip_5:
    movs	r0, #0
    b	.L_return
.L_skip:
    add	r1, r2, #0
    b	.L_loop
.L_skip_4:
    add	r1, r3, #0
    b	.L_loop
.L_skip_3:
    lsl	r0, r1, #3
    sub	r0, r0, r1
    lsl	r0, r0, #2
    add	r0, r6, r0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
