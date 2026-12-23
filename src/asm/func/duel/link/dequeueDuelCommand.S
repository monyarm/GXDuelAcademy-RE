.file "dequeueDuelCommand.S"
.thumb
DequeueDuelCommand:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    mov	r8, r0
    ldr	r2, =SysState
    movs	r0, #224
    lsl	r0, r0, #1
    add	r6, r2, r0
    ldr	r1, [r6, #0]
    ldr	r3, =0x000004A4
    mov	r9, r3
    add	r1, r9
    movs	r0, #8
    ldrb	r5, [r1, #0]
    orr	r0, r5
    strb	r0, [r1, #0]
    ldr	r0, [r6, #0]
    add	r3, r0, r3
    ldrb	r1, [r3, #0]
    movs	r0, #32
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #9
    neg	r0, r0
    and	r0, r1
    strb	r0, [r3, #0]
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #33
    neg	r0, r0
    and	r0, r1
    strb	r0, [r3, #0]
    ldr	r1, [r6, #0]
    movs	r3, #149
    lsl	r3, r3, #3
    add	r0, r1, r3
    ldr	r7, =0x000004AA
    add	r4, r1, r7
    ldrh	r0, [r0, #0]
    ldrh	r5, [r4, #0]
    cmp	r0, r5
    bne	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    ldrh	r3, [r4, #0]
    lsl	r0, r3, #3
    sub	r0, r0, r3
    lsl	r0, r0, #1
    ldr	r5, =0x000004AC
    add	r0, r0, r5
    add	r5, r1, r0
    ldrh	r0, [r5, #0]
    lsr	r1, r0, #8
    movs	r0, #240
    and	r1, r0
    cmp	r1, #144
    beq	.L_skip_5
    cmp	r1, #160
    beq	.L_skip_6
    add	r0, r3, #1
    strh	r0, [r4, #0]
    ldr	r1, [r6, #0]
    add	r1, r1, r7
    movs	r0, #63
    ldrh	r3, [r1, #0]
    and	r0, r3
    strh	r0, [r1, #0]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    add	r1, r5, #2
    mov	r0, r8
    movs	r2, #12
    bl	LoadDataInWordChuncks
    ldr	r0, [r6, #0]
    add	r0, r0, r7
    ldrh	r1, [r0, #0]
    add	r1, #1
    strh	r1, [r0, #0]
    ldr	r1, [r6, #0]
    add	r1, r1, r7
    movs	r0, #63
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    ldr	r1, [r6, #0]
    add	r1, r9
    movs	r0, #9
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #1
    b	.L_return
.L_skip_6:
    add	r0, r3, #0
    bl	IsLinkPacketComplete
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_7
    ldr	r1, [r6, #0]
    add	r1, r9
    movs	r0, #9
    neg	r0, r0
    ldrb	r5, [r1, #0]
    and	r0, r5
    b	.L_skip_8
.L_skip_7:
    ldrh	r4, [r5, #0]
    lsr	r1, r4, #8
    movs	r0, #240
    and	r1, r0
    cmp	r1, #160
    beq	.L_skip_9
    cmp	r1, #176
    bne	.L_skip_10
    lsl	r4, r4, #24
    lsr	r4, r4, #24
    add	r1, r5, #2
    mov	r0, r8
    movs	r2, #12
    bl	LoadDataInWordChuncks
    ldr	r0, [r6, #0]
    add	r0, r0, r7
    ldrh	r1, [r0, #0]
    add	r1, #1
    strh	r1, [r0, #0]
    ldr	r1, [r6, #0]
    add	r1, r1, r7
    movs	r0, #63
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    ldr	r1, [r6, #0]
    ldr	r3, =0x000004A4
    add	r1, r1, r3
    movs	r5, #9
    neg	r5, r5
    add	r0, r5, #0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    lsl	r4, r4, #1
    add	r0, r4, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    lsl	r0, r4, #24
    lsr	r0, r0, #23
    add	r0, r8
    add	r1, r5, #2
    movs	r2, #12
    bl	LoadDataInWordChuncks
    ldr	r0, [r6, #0]
    add	r0, r0, r7
    ldrh	r1, [r0, #0]
    add	r1, #1
    strh	r1, [r0, #0]
    ldr	r1, [r6, #0]
    add	r1, r1, r7
    movs	r0, #63
    ldrh	r3, [r1, #0]
    and	r0, r3
    strh	r0, [r1, #0]
.L_skip_10:
    ldr	r2, [r6, #0]
    ldr	r5, =0x000004AA
    add	r1, r2, r5
    ldrh	r3, [r1, #0]
    lsl	r0, r3, #3
    sub	r0, r0, r3
    lsl	r0, r0, #1
    add	r5, #2
    add	r0, r0, r5
    add	r5, r2, r0
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r1, #224
    lsl	r1, r1, #1
    add	r0, r2, r1
    ldr	r1, [r0, #0]
    ldr	r2, =0x000004A4
    add	r1, r1, r2
    movs	r0, #9
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
.L_skip_8:
    strb	r0, [r1, #0]
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
