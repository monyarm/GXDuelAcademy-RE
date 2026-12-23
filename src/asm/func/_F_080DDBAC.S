.file "_F_080DDBAC.S"
.thumb
F_080DDBAC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    mov	r9, r0
    mov	sl, r1
    ldr	r3, =REG_IME
    movs	r0, #0
    strh	r0, [r3, #0]
    ldr	r2, =REG_IE
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FF3F
    and	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #1
    strh	r0, [r3, #0]
    movs	r0, #0
    str	r0, [sp, #0]
    ldr	r4, =SysState + SysState_unk_230
    ldr	r2, =PLTT + 0x116
    mov	r0, sp
    add	r1, r4, #0
    bl	CpuSet
    movs	r0, #212
    lsl	r0, r0, #2
    add	r1, r4, r0
    movs	r2, #221
    lsl	r2, r2, #2
    add	r0, r4, r2
    str	r0, [r1, #0]
    movs	r6, #213
    lsl	r6, r6, #2
    add	r1, r4, r6
    add	r2, #48
    add	r0, r4, r2
    str	r0, [r1, #0]
    add	r6, #4
    add	r1, r4, r6
    add	r2, #48
    add	r0, r4, r2
    str	r0, [r1, #0]
    movs	r2, #0
    sub	r6, #16
    add	r6, r6, r4
    mov	r8, r6
    movs	r0, #206
    lsl	r0, r0, #2
    add	r0, r0, r4
    mov	ip, r0
    movs	r3, #0
.L_loop_2:
    ldr	r1, =0x0000033A
    add	r7, r4, r1
    movs	r6, #255
    add	r5, r4, #0
.L_loop:
    mov	r0, r8
    add	r1, r2, r0
    ldrb	r0, [r1, #0]
    orr	r0, r6
    strb	r0, [r1, #0]
    mov	r1, ip
    add	r0, r2, r1
    strb	r3, [r0, #0]
    add	r0, r2, r7
    strb	r3, [r0, #0]
    add	r0, r2, #1
    lsl	r0, r0, #24
    lsr	r2, r0, #24
    cmp	r2, #1
    bls	.L_loop
    ldr	r2, =0x00000346
    add	r0, r5, r2
    movs	r3, #0
    strh	r3, [r0, #0]
    ldr	r4, =REG_RCNT
    movs	r6, #192
    lsl	r6, r6, #8
    add	r0, r6, #0
    strh	r0, [r4, #0]
    ldr	r2, =REG_SIOCNT
    movs	r1, #128
    lsl	r1, r1, #5
    add	r0, r1, #0
    strh	r0, [r2, #0]
    strh	r3, [r2, #0]
    movs	r0, #3
    strh	r0, [r2, #0]
    ldrh	r0, [r2, #0]
    movs	r6, #128
    lsl	r6, r6, #6
    add	r1, r6, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    strh	r3, [r4, #0]
    movs	r0, #211
    lsl	r0, r0, #2
    add	r1, r5, r0
    movs	r0, #12
    str	r0, [r1, #0]
    movs	r6, #216
    lsl	r6, r6, #2
    add	r1, r5, r6
    movs	r0, #128
    lsl	r0, r0, #5
    strh	r0, [r1, #0]
    mov	r0, r9
    str	r0, [r5, #0]
    mov	r1, sl
    str	r1, [r5, #4]
    add	r4, #212
    strh	r3, [r4, #0]
    ldr	r3, =REG_IE
    ldrh	r0, [r3, #0]
    movs	r1, #128
    orr	r0, r1
    strh	r0, [r3, #0]
    ldr	r0, =F_080DDA84+1
    mov	r6, r9
    str	r0, [r6, #0]
    mov	r1, sl
    str	r0, [r1, #0]
    ldrh	r0, [r2, #0]
    movs	r6, #128
    lsl	r6, r6, #7
    add	r1, r6, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r6, #1
    strh	r6, [r4, #0]
    ldr	r0, =0x0000042C
    add	r1, r5, r0
    ldr	r0, [r2, #0]
    str	r0, [r1, #0]
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip
    strh	r0, [r4, #0]
    ldrh	r0, [r3, #0]
    movs	r1, #64
    orr	r0, r1
    strh	r0, [r3, #0]
    strh	r6, [r4, #0]
.L_skip:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
