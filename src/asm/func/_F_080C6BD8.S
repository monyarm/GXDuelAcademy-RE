.file "_F_080C6BD8.S"
.thumb
F_080C6BD8:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    ldr	r4, =PdaScreen
    ldrb	r0, [r4, #1]
    mov	ip, r0
    mov	r1, ip
    lsl	r0, r1, #25
    lsr	r3, r0, #30
    cmp	r3, #1
    beq	.L_skip
    cmp	r3, #1
    bgt	.L_skip_2
    cmp	r3, #0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r3, #2
    beq	.L_skip_5
    cmp	r3, #3
    beq	.L_skip
    b	.L_skip_4
.L_skip_3:
    ldrh	r1, [r4, #4]
    add	r1, #1
    strh	r1, [r4, #4]
    ldr	r2, =D_097F3520
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r5, r0, #27
    lsr	r0, r5, #30
    lsl	r0, r0, #1
    add	r0, r0, r2
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldrh	r0, [r0, #0]
    cmp	r1, r0
    bcc	.L_skip_4
    ldr	r7, [r4, #0]
    lsl	r2, r7, #11
    lsr	r6, r2, #26
    lsr	r1, r5, #30
    add	r0, r1, #1
    asr	r0, r0, #2
    cmp	r6, r0
    bgt	.L_skip_6
    movs	r0, #97
    neg	r0, r0
    mov	r1, ip
    and	r0, r1
    movs	r1, #32
    orr	r0, r1
    strb	r0, [r4, #1]
    ldr	r0, [r4, #0]
    ldr	r1, =~PdaScreen_unk_0_15_MASK
    and	r0, r1
    str	r0, [r4, #0]
    strh	r3, [r4, #4]
.L_skip:
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_6:
    lsr	r2, r2, #26
    lsr	r0, r5, #30
    add	r1, r0, #1
    asr	r0, r1, #2
    add	r0, #1
    sub	r0, r2, r0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r1, #63
    and	r0, r1
    lsl	r0, r0, #15
    ldr	r1, =~PdaScreen_unk_0_15_MASK
    and	r1, r7
    orr	r1, r0
    str	r1, [r4, #0]
    strh	r3, [r4, #4]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldrh	r1, [r4, #4]
    add	r1, #1
    movs	r7, #0
    strh	r1, [r4, #4]
    ldr	r2, =D_097F3520
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r3, r0, #27
    lsr	r0, r3, #30
    lsl	r0, r0, #1
    add	r0, r0, r2
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldrh	r0, [r0, #0]
    cmp	r1, r0
    bcc	.L_skip_4
    ldr	r5, [r4, #0]
    lsl	r0, r5, #11
    lsr	r2, r0, #26
    lsr	r0, r3, #30
    add	r1, r0, #1
    asr	r0, r1, #2
    add	r0, #1
    add	r0, r2, r0
    movs	r1, #63
    and	r0, r1
    lsl	r0, r0, #15
    ldr	r1, =~PdaScreen_unk_0_15_MASK
    and	r1, r5
    orr	r1, r0
    str	r1, [r4, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #26
    cmp	r1, r6
    bcc	.L_skip_7
    movs	r0, #96
    ldrb	r1, [r4, #1]
    orr	r0, r1
    strb	r0, [r4, #1]
    strh	r7, [r4, #4]
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    strh	r7, [r4, #4]
.L_skip_4:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
