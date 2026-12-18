.file "_F_080A4E98.S"
.thumb
F_080A4E98:
    push	{r4, r5, r6, lr}
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r3, [r0, #0]
    add	r0, r3, #0
    add	r0, #76
    ldrh	r2, [r0, #0]
    add	r6, r2, #0
    sub	r6, #64
    cmp	r6, #0
    ble	.L_return
    movs	r0, #86
    add	r0, r0, r3
    mov	ip, r0
    ldrh	r0, [r0, #0]
    add	r0, #16
    movs	r5, #0
    mov	r1, ip
    strh	r0, [r1, #0]
    lsl	r0, r0, #16
    ldr	r1, =0x03BF0000
    cmp	r0, r1
    bls	.L_skip
    mov	r0, ip
    ldrh	r1, [r0, #0]
    sub	r2, #48
    lsl	r4, r2, #1
    add	r0, r4, #0
    add	r0, #60
    lsl	r0, r0, #4
    cmp	r1, r0
    bge	.L_skip_2
    ldr	r2, =0xFFFFFC40
    add	r0, r1, r2
    asr	r2, r0, #5
    add	r0, r3, #0
    add	r0, #82
    strh	r5, [r0, #0]
    movs	r0, #255
    and	r2, r0
    add	r0, r3, #0
    add	r0, #84
    strh	r2, [r0, #0]
    b	.L_return
    .ltorg
.L_skip_2:
    add	r0, r4, #0
    add	r0, #120
    lsl	r4, r0, #4
    cmp	r1, r4
    bge	.L_skip_3
    add	r0, r3, #0
    add	r0, #82
    strh	r5, [r0, #0]
    add	r0, #2
    strh	r2, [r0, #0]
    b	.L_return
.L_skip_3:
    lsl	r0, r2, #6
    movs	r2, #240
    lsl	r2, r2, #3
    add	r0, r0, r2
    cmp	r1, r0
    bge	.L_skip_4
    sub	r0, r1, r4
    asr	r2, r0, #5
    add	r0, r3, #0
    add	r0, #82
    strh	r5, [r0, #0]
    add	r0, r2, #0
    sub	r0, #16
    sub	r0, r6, r0
    add	r1, r3, #0
    add	r1, #84
    strh	r0, [r1, #0]
    b	.L_return
.L_skip_4:
    mov	r0, ip
    strh	r5, [r0, #0]
.L_skip:
    add	r0, r3, #0
    add	r0, #82
    strh	r5, [r0, #0]
    add	r0, #2
    strh	r5, [r0, #0]
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
