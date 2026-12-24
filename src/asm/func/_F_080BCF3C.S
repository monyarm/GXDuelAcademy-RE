.file "_F_080BCF3C.S"
.thumb
F_080BCF3C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r3, =SysState
    movs	r1, #228
    lsl	r1, r1, #1
    add	r0, r3, r1
    ldr	r5, [r0, #0]
    cmp	r5, #0
    bne	.L_skip
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    movs	r2, #0
    mov	sl, r2
    movs	r0, #204
    lsl	r0, r0, #1
    add	r2, r5, r0
    movs	r0, #9
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    strb	r0, [r2, #0]
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_2
    movs	r0, #240
    lsl	r0, r0, #4
    strh	r0, [r5, #24]
    movs	r0, #1
    ldrb	r1, [r2, #0]
    orr	r0, r1
    strb	r0, [r2, #0]
.L_skip_2:
    ldrb	r6, [r5, #24]
    ldrh	r0, [r5, #24]
    lsr	r0, r0, #8
    mov	r8, r0
    movs	r1, #0
    mov	r9, r1
    movs	r1, #22
    ldrsh	r0, [r5, r1]
    cmp	r0, #1
    beq	.L_skip_3
    cmp	r0, #1
    bgt	.L_skip_4
    cmp	r0, #0
    beq	.L_skip_5
    b	.L_skip_6
.L_skip_4:
    cmp	r0, #2
    beq	.L_skip_7
    b	.L_skip_6
.L_skip_5:
    movs	r2, #1
    mov	r9, r2
    movs	r0, #1
    neg	r0, r0
    add	r8, r0
    mov	r1, r8
    cmp	r1, #0
    beq	.L_skip_8
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r3, r2
    movs	r0, #3
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_9
    movs	r0, #163
    lsl	r0, r0, #1
    add	r1, r3, r0
    sub	r0, #70
    b	.L_skip_10
.L_skip_8:
    ldrh	r0, [r5, #22]
    add	r0, #1
    strh	r0, [r5, #22]
    b	.L_skip_6
.L_skip_3:
    movs	r2, #1
    mov	r9, r2
    movs	r0, #163
    lsl	r0, r0, #1
    add	r1, r3, r0
    add	r0, #173
.L_skip_10:
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_6
.L_skip_9:
    movs	r1, #0
    mov	r8, r1
    movs	r0, #2
    strh	r0, [r5, #22]
    b	.L_skip_6
.L_skip_7:
    ldrb	r1, [r2, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_11
    movs	r0, #5
    b	.L_skip_12
.L_skip_11:
    movs	r0, #4
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_13
    movs	r0, #7
    b	.L_skip_12
.L_skip_13:
    movs	r0, #3
.L_skip_12:
    strh	r0, [r5, #20]
    movs	r2, #1
    mov	sl, r2
.L_skip_6:
    mov	r3, r9
    cmp	r3, #1
    beq	.L_skip_14
    mov	r0, r8
    lsl	r0, r0, #24
    mov	ip, r0
    mov	r1, sl
    cmp	r1, #1
    bne	.L_skip_15
.L_skip_14:
    ldr	r0, [r5, #0]
    movs	r1, #6
    and	r0, r1
    neg	r4, r0
    orr	r4, r0
    lsr	r4, r4, #31
    bl	GetDialogueMap
    ldrb	r2, [r5, #16]
    lsl	r1, r2, #1
    add	r0, r0, r1
    ldrb	r3, [r5, #18]
    lsl	r1, r3, #1
    add	r0, r0, r1
    ldrh	r2, [r5, #16]
    lsr	r1, r2, #8
    ldrh	r3, [r5, #18]
    lsr	r2, r3, #8
    add	r1, r1, r2
    lsl	r1, r1, #6
    sub	r1, #196
    add	r7, r0, r1
    ldrh	r1, [r5, #8]
    lsr	r0, r1, #8
    lsl	r0, r0, #28
    lsr	r3, r0, #16
    ldrh	r2, [r5, #12]
    add	r0, r2, r4
    orr	r0, r3
    strh	r0, [r7, #0]
    add	r0, r7, #0
    add	r0, #64
    ldrh	r1, [r5, #12]
    add	r4, r1, r4
    orr	r4, r3
    strh	r4, [r0, #0]
    ldr	r1, [r5, #0]
    mov	r2, r8
    lsl	r2, r2, #24
    mov	ip, r2
    mov	r2, r9
    cmp	r2, #1
    bne	.L_skip_15
    add	r6, #2
    ldrh	r4, [r5, #12]
    mov	r8, r0
    cmp	r6, #47
    ble	.L_skip_16
.L_loop:
    sub	r6, #48
    cmp	r6, #47
    bgt	.L_loop
.L_skip_16:
    movs	r0, #6
    and	r1, r0
    cmp	r1, #0
    bne	.L_skip_17
    ldr	r2, =table_17D738C
    b	.L_skip_18
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_17:
    ldr	r2, =table_17D7380
.L_skip_18:
    asr	r1, r6, #4
    lsl	r1, r1, #2
    add	r0, r1, r2
    ldrh	r0, [r0, #0]
    add	r0, r0, r4
    orr	r0, r3
    strh	r0, [r7, #0]
    add	r2, #2
    add	r1, r1, r2
    ldrh	r2, [r5, #12]
    ldrh	r1, [r1, #0]
    add	r0, r2, r1
    orr	r0, r3
    mov	r3, r8
    strh	r0, [r3, #0]
.L_skip_15:
    lsl	r0, r6, #24
    lsr	r0, r0, #24
    mov	r2, ip
    lsr	r1, r2, #16
    orr	r0, r1
    strh	r0, [r5, #24]
    mov	r0, sl
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
