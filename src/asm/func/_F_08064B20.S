.file "_F_08064B20.S"
.thumb
F_08064B20:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r1, =PlayerDuelData
    ldr	r0, =UnkRam_0202787E - PlayerDuelData
    add	r7, r1, r0
    ldrb	r4, [r7, #0]
    lsl	r0, r4, #30
    lsr	r3, r0, #31
    ldr	r2, =0x00005634
    add	r6, r1, r2
    ldr	r5, [r6, #0]
    lsl	r2, r5, #9
    lsr	r0, r2, #24
    mov	r8, r1
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r0, #100
    bne	.L_skip_4
    ldr	r0, =UnkRam_02019EE0
    ldr	r1, =0xFFFFFE01
    ldrh	r2, [r0, #0]
    and	r1, r2
    movs	r2, #12
    orr	r1, r2
    strh	r1, [r0, #0]
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #3
    neg	r0, r0
    and	r0, r4
    strb	r0, [r7, #0]
    lsr	r1, r2, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #15
    ldr	r0, =0xFF807FFF
    and	r0, r5
    orr	r0, r1
    str	r0, [r6, #0]
    b	.L_skip_5
    .ltorg
.L_skip:
    movs	r0, #12
    cmp	r3, #0
    beq	.L_skip_6
    ldr	r0, =0x0000800C
.L_skip_6:
    bl	F_080220D4
    ldr	r2, [r6, #0]
    lsl	r1, r2, #9
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #15
    ldr	r0, =0xFF807FFF
    and	r0, r2
    orr	r0, r1
    str	r0, [r6, #0]
    b	.L_skip_5
    .ltorg
.L_skip_4:
    ldr	r0, [pc, #20]
    mul	r0, r3
    add	r0, r8
    ldr	r1, =0x00002AA6
    add	r2, r0, r1
    ldrb	r1, [r2, #0]
    lsl	r0, r1, #31
    cmp	r0, #0
    bne	.L_skip_7
    movs	r0, #1
    b	.L_return
    .hword 0x0000
    cmp	r3, #8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    movs	r0, #2
    neg	r0, r0
    and	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, =str_skip_this_turn
    bl	AskQuestion
    ldr	r2, =0x00005634
    add	r2, r8
    ldr	r0, [r2, #0]
    ldr	r1, =0xFF807FFF
    and	r0, r1
    movs	r1, #200
    lsl	r1, r1, #14
    orr	r0, r1
    str	r0, [r2, #0]
.L_skip_5:
    movs	r0, #0
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
