.file "_F_080D2BE8.S"
.thumb
F_080D2BE8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r2, =UnkRam_0203B630
    ldr	r0, =0x000017A7
    add	r0, r0, r2
    mov	ip, r0
    ldrb	r5, [r0, #0]
    lsr	r1, r5, #1
    ldr	r3, =0x000017A8
    add	r4, r2, r3
    movs	r7, #1
    add	r0, r7, #0
    ldrb	r6, [r4, #0]
    and	r0, r6
    lsl	r0, r0, #7
    orr	r0, r1
    cmp	r0, #0
    bne	.L_skip
    b	.L_return
.L_skip:
    cmp	r0, #1
    beq	.L_skip_2
    cmp	r0, #2
    beq	.L_skip_3
    add	r0, r7, #0
    and	r0, r5
    mov	r1, ip
    strb	r0, [r1, #0]
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r4, #0]
    and	r0, r2
    strb	r0, [r4, #0]
    b	.L_return
    .ltorg
.L_skip_2:
    ldr	r3, =0x000017AA
    add	r1, r2, r3
    ldrh	r0, [r1, #0]
    add	r0, #8
    strh	r0, [r1, #0]
    ldr	r6, =0x000017A6
    add	r6, r6, r2
    mov	r8, r6
    ldrh	r2, [r6, #0]
    lsl	r0, r2, #23
    lsr	r0, r0, #24
    ldrh	r3, [r1, #0]
    add	r1, r0, r3
    add	r2, r1, #0
    add	r2, #12
    add	r0, r2, #0
    asr	r0, r0, #8
    lsl	r0, r0, #8
    sub	r0, r2, r0
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    cmp	r3, #47
    bls	.L_skip_4
    add	r0, r7, #0
    and	r0, r5
    mov	r1, ip
    strb	r0, [r1, #0]
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r4, #0]
    and	r0, r2
    strb	r0, [r4, #0]
    mov	r4, r8
    ldrh	r3, [r4, #0]
    lsl	r0, r3, #23
    lsr	r1, r0, #24
    add	r2, r1, #0
    add	r2, #48
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r6, =0x000017AA
    add	r1, r2, r6
    ldrh	r0, [r1, #0]
    add	r0, #8
    strh	r0, [r1, #0]
    ldr	r0, =0x000017A6
    add	r0, r0, r2
    mov	r8, r0
    ldrh	r2, [r0, #0]
    lsl	r0, r2, #23
    lsr	r0, r0, #24
    ldrh	r3, [r1, #0]
    ldr	r6, =0xFFFFFF00
    add	r1, r3, r6
    sub	r2, r0, r1
    add	r1, r2, #0
    add	r1, #12
    add	r0, r1, #0
    cmp	r1, #0
    bge	.L_skip_6
    ldr	r6, =0x0000010B
    add	r0, r2, r6
.L_skip_6:
    asr	r0, r0, #8
    lsl	r0, r0, #8
    sub	r0, r1, r0
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    cmp	r3, #47
    bls	.L_skip_4
    add	r0, r7, #0
    and	r0, r5
    mov	r1, ip
    strb	r0, [r1, #0]
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r4, #0]
    and	r0, r2
    strb	r0, [r4, #0]
    mov	r4, r8
    ldrh	r3, [r4, #0]
    lsl	r0, r3, #23
    lsr	r1, r0, #24
    add	r2, r1, #0
    add	r2, #208
.L_skip_5:
    add	r0, r2, #0
    asr	r0, r0, #8
    lsl	r0, r0, #8
    sub	r0, r2, r0
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #1
    ldr	r1, =0xFFFFFE01
    and	r1, r3
    orr	r1, r0
    mov	r0, r8
    strh	r1, [r0, #0]
    lsl	r1, r1, #23
    lsr	r1, r1, #24
    add	r2, r1, #0
    add	r2, #12
    add	r0, r2, #0
    asr	r0, r0, #8
    lsl	r0, r0, #8
    sub	r0, r2, r0
    lsl	r0, r0, #16
    lsr	r2, r0, #16
.L_skip_4:
    ldr	r1, =REG_BG1HOFS
    movs	r4, #128
    lsl	r4, r4, #1
    add	r0, r4, #0
    sub	r0, r0, r2
    strh	r0, [r1, #0]
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
