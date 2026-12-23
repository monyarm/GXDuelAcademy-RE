.file "_F_080DDA84.S"
.thumb
F_080DDA84:
    push	{r4, r5, r6, r7, lr}
    ldr	r2, =SysState + SysState_unk_634
    ldr	r0, =REG_SIODATA32
    ldr	r1, [r0, #4]
    ldr	r0, [r0, #0]
    str	r0, [r2, #0]
    str	r1, [r2, #4]
    ldr	r0, =0x0000FEFE
    ldrh	r1, [r2, #0]
    cmp	r1, r0
    bne	.L_skip
    add	r1, r2, #0
    sub	r1, #184
    ldr	r0, [r1, #0]
    cmp	r0, #9
    ble	.L_skip
    movs	r0, #3
    neg	r0, r0
    str	r0, [r1, #0]
    ldr	r4, =0xFFFFFBFC
    add	r5, r2, r4
    b	.L_skip_2
    .ltorg
.L_skip:
    ldr	r0, =SysState + SysState_unk_230
    movs	r1, #211
    lsl	r1, r1, #2
    add	r2, r0, r1
    ldr	r1, [r2, #0]
    add	r5, r0, #0
    cmp	r1, #0
    blt	.L_skip_2
    ldr	r4, =0x0000041C
    add	r1, r5, r4
    movs	r0, #0
    str	r0, [r1, #0]
    add	r4, r1, #0
    mov	ip, r2
    movs	r0, #212
    lsl	r0, r0, #2
    add	r7, r5, r0
    ldr	r1, =0x00000404
    add	r6, r5, r1
.L_loop:
    ldr	r0, [r4, #0]
    mov	r1, ip
    ldr	r2, [r1, #0]
    ldr	r3, [r7, #0]
    lsl	r2, r2, #1
    lsl	r1, r0, #1
    add	r0, r1, r0
    lsl	r0, r0, #3
    add	r0, r0, r3
    add	r2, r2, r0
    add	r1, r1, r6
    ldrh	r0, [r1, #0]
    strh	r0, [r2, #0]
    ldr	r0, [r4, #0]
    add	r0, #1
    str	r0, [r4, #0]
    cmp	r0, #1
    ble	.L_loop
    movs	r4, #211
    lsl	r4, r4, #2
    add	r0, r5, r4
    ldr	r0, [r0, #0]
    cmp	r0, #9
    bne	.L_skip_2
    ldr	r1, =0x0000040C
    add	r0, r5, r1
    add	r4, #8
    add	r2, r5, r4
    ldr	r3, [r2, #0]
    str	r3, [r0, #0]
    movs	r0, #212
    lsl	r0, r0, #2
    add	r1, r5, r0
    ldr	r0, [r1, #0]
    str	r0, [r2, #0]
    str	r3, [r1, #0]
    sub	r4, #19
    add	r1, r5, r4
    movs	r0, #1
    strb	r0, [r1, #0]
.L_skip_2:
    add	r1, r5, #0
    movs	r0, #211
    lsl	r0, r0, #2
    add	r2, r1, r0
    ldr	r0, [r2, #0]
    cmp	r0, #10
    bgt	.L_skip_3
    add	r0, #1
    str	r0, [r2, #0]
.L_skip_3:
    ldr	r4, =0x0000033E
    add	r3, r1, r4
    ldrb	r0, [r3, #0]
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r1, =REG_TM3CNT_H
    movs	r0, #0
    strh	r0, [r1, #0]
.L_skip_4:
    ldr	r0, [r2, #0]
    cmp	r0, #9
    bgt	.L_return
    cmp	r0, #0
    blt	.L_skip_5
    ldr	r2, =REG_SIOCNT
    lsl	r0, r0, #1
    movs	r4, #215
    lsl	r4, r4, #2
    add	r1, r5, r4
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    strh	r0, [r2, #2]
.L_skip_5:
    ldrb	r0, [r3, #0]
    cmp	r0, #0
    beq	.L_return
    ldr	r2, =REG_SIOCNT
    ldrh	r0, [r2, #0]
    movs	r1, #128
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, =REG_TM3CNT_H
    movs	r0, #192
    strh	r0, [r1, #0]
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
