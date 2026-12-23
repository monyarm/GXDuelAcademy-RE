.file "_F_080DDFF8.S"
.thumb
F_080DDFF8:
    push	{r4, r5, r6, r7, lr}
    mov	ip, r0
    add	r3, r1, #0
    ldr	r4, =SysState + SysState_unk_230
    ldr	r1, =0x0000042C
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #29
    lsr	r0, r0, #31
    lsl	r1, r0, #1
    movs	r2, #131
    lsl	r2, r2, #3
    add	r0, r4, r2
    add	r5, r1, r0
    ldrh	r6, [r5, #0]
    cmp	r6, #0
    beq	.L_skip
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    sub	r0, r3, #1
    cmp	r0, #255
    bhi	.L_skip_2
    movs	r2, #130
    lsl	r2, r2, #3
    add	r0, r4, r2
    add	r2, r1, r0
    add	r0, r3, #0
    add	r0, #16
    cmp	r0, #0
    bge	.L_skip_3
    add	r0, #15
.L_skip_3:
    asr	r0, r0, #4
    movs	r7, #0
    strh	r0, [r2, #0]
    add	r0, r3, #1
    strh	r0, [r5, #0]
    ldr	r2, =SysState - UnkRam_03000270 + SysState_unk_644
    add	r0, r4, r2
    add	r0, r1, r0
    strh	r6, [r0, #0]
    cmp	r3, #14
    bgt	.L_skip_4
    movs	r0, #192
    lsl	r0, r0, #6
    add	r1, r0, #0
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r2, #128
    lsl	r2, r2, #6
    add	r1, r2, #0
.L_skip_5:
    add	r0, r3, #0
    orr	r0, r1
    strh	r0, [r4, #8]
    ldr	r4, =SysState + SysState_unk_23A
    lsr	r2, r3, #31
    add	r2, r3, r2
    lsl	r2, r2, #10
    lsr	r2, r2, #11
    mov	r0, ip
    add	r1, r4, #0
    bl	CpuSet
    sub	r4, #2
    add	r0, r4, #0
    bl	F_080DDD58
.L_skip_2:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
