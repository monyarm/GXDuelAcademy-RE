.file "_F_0809451C.S"
.thumb
F_0809451C:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    movs	r6, #0
    movs	r7, #160
    lsl	r7, r7, #1
    cmp	r1, #240
    bls	.L_skip
    add	r3, r1, #0
    sub	r3, #240
    add	r0, r3, #0
    cmp	r3, #0
    bge	.L_skip_2
    add	r0, r1, #0
    sub	r0, #209
.L_skip_2:
    asr	r4, r0, #5
    lsl	r1, r4, #16
    lsr	r6, r1, #16
    ldr	r0, =DuelFieldState
    ldrh	r0, [r0, #10]
    sub	r2, r0, r6
    lsr	r0, r1, #19
    cmp	r0, #0
    beq	.L_skip_3
    lsl	r0, r0, #6
    add	r0, r0, r7
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    movs	r0, #7
    and	r6, r0
.L_skip_3:
    lsl	r0, r4, #5
    sub	r0, r3, r0
    add	r0, #240
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    b	.L_skip_4
    .ltorg
.L_skip:
    lsr	r0, r0, #21
    add	r2, r0, #1
.L_skip_4:
    cmp	r2, #9
    ble	.L_skip_5
    movs	r2, #9
.L_skip_5:
    cmp	r2, #0
    ble	.L_return
    movs	r0, #188
    lsl	r0, r0, #2
    sub	r4, r0, r1
    add	r5, r2, #0
.L_loop:
    movs	r0, #145
    lsl	r0, r0, #16
    orr	r0, r4
    lsl	r2, r6, #2
    add	r2, r7, r2
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #129
    lsl	r1, r1, #7
    bl	AddOamEntry
    add	r0, r6, #1
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    cmp	r6, #7
    bls	.L_skip_6
    movs	r6, #0
    add	r0, r7, #0
    add	r0, #64
    lsl	r0, r0, #16
    lsr	r7, r0, #16
.L_skip_6:
    add	r4, #32
    sub	r5, #1
    cmp	r5, #0
    bne	.L_loop
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
