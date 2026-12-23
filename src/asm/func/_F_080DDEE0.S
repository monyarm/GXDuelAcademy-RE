.file "_F_080DDEE0.S"
.thumb
F_080DDEE0:
    push	{r4, r5, r6, r7, lr}
    add	r7, r0, #0
    ldr	r5, =SysState + SysState_unk_230
    ldr	r1, =0x0000033F
    add	r0, r5, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    beq	.L_skip_2
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r2, =0x0000042C
    add	r1, r5, r2
    ldr	r6, =REG_SIOCNT
    ldr	r0, [r6, #0]
    str	r0, [r1, #0]
    ldrb	r1, [r1, #0]
    movs	r4, #136
    and	r4, r1
    cmp	r4, #8
    bne	.L_skip_3
    movs	r0, #4
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r1, r0, #24
    cmp	r1, #0
    bne	.L_skip_4
    movs	r3, #211
    lsl	r3, r3, #2
    add	r0, r5, r3
    ldr	r0, [r0, #0]
    cmp	r0, #12
    bne	.L_skip_4
    ldr	r3, =REG_IME
    strh	r1, [r3, #0]
    ldr	r2, =REG_IE
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FF7F
    and	r0, r1
    strh	r0, [r2, #0]
    ldrh	r0, [r2, #0]
    movs	r1, #64
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r2, #1
    strh	r2, [r3, #0]
    ldrb	r1, [r6, #1]
    movs	r0, #65
    neg	r0, r0
    and	r0, r1
    strb	r0, [r6, #1]
    ldr	r1, =REG_IF
    movs	r0, #192
    strh	r0, [r1, #0]
    sub	r1, #246
    ldr	r0, =0x0000B1FC
    str	r0, [r1, #0]
    ldr	r1, =0x0000033E
    add	r0, r5, r1
    strb	r4, [r0, #0]
    movs	r3, #209
    lsl	r3, r3, #2
    add	r0, r5, r3
    strb	r2, [r0, #0]
.L_skip_4:
    ldr	r1, =SysState + SysState_unk_230
    movs	r0, #216
    lsl	r0, r0, #2
    add	r2, r1, r0
    ldrh	r0, [r2, #0]
    cmp	r0, #0
    bne	.L_skip_5
    movs	r0, #128
    lsl	r0, r0, #5
    strh	r0, [r2, #0]
.L_skip_5:
    ldr	r2, =0x0000033F
    add	r1, r1, r2
    movs	r0, #1
    strb	r0, [r1, #0]
.L_skip_2:
    add	r0, r7, #0
    bl	F_080DDDA0
    ldr	r2, =SysState + SysState_unk_230
    ldr	r3, =0x00000434
    add	r1, r2, r3
    strh	r0, [r1, #0]
    movs	r1, #3
    and	r1, r0
    cmp	r1, #0
    bne	.L_skip_3
    ldr	r1, =0x0000033E
    add	r0, r2, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #8
    bne	.L_skip_3
    bl	F_080DDA44
.L_skip_3:
    ldr	r0, =SysState + SysState_unk_230
    ldr	r3, =0x00000434
    add	r2, r0, r3
    ldrh	r1, [r2, #0]
    sub	r3, #246
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    cmp	r0, #8
    bne	.L_skip_6
    movs	r0, #128
    orr	r1, r0
.L_skip_6:
    strh	r1, [r2, #0]
    ldrh	r0, [r2, #0]
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
