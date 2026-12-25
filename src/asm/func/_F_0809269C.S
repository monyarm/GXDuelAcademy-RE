.file "_F_0809269C.S"
.thumb
F_0809269C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #28
    mov	r9, r0
    ldr	r1, =DuelFieldState
    add	r0, r1, #0
    add	r0, #40
    ldrb	r0, [r0, #0]
    str	r0, [sp, #0]
    add	r3, r1, #0
    add	r3, #41
    ldrb	r0, [r3, #0]
    str	r0, [sp, #4]
    add	r0, r1, #0
    add	r0, #42
    ldrb	r0, [r0, #0]
    str	r0, [sp, #8]
    add	r0, r1, #0
    add	r0, #43
    ldrb	r0, [r0, #0]
    str	r0, [sp, #12]
    add	r0, r1, #0
    add	r0, #44
    ldrb	r0, [r0, #0]
    str	r0, [sp, #16]
    movs	r2, #0
    str	r2, [sp, #24]
    ldr	r0, [sp, #4]
    add	r0, #1
    strb	r0, [r3, #0]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    add	r2, r1, #0
    cmp	r0, #5
    bls	.L_skip
    mov	r4, sp
    ldrb	r4, [r4, #24]
    strb	r4, [r3, #0]
.L_skip:
    movs	r5, #0
    str	r5, [sp, #20]
    ldr	r0, =Duelist
    mov	sl, r0
.L_loop_3:
    add	r3, r2, #0
    add	r3, #41
    ldrb	r0, [r3, #0]
    cmp	r0, #0
    beq	.L_skip_2
    cmp	r0, #5
    beq	.L_skip_3
    movs	r6, #0
    b	.L_skip_4
    .ltorg
.L_skip_2:
    movs	r6, #0
    mov	r4, sl
    ldrb	r4, [r4, #27]
    lsr	r1, r4, #7
    movs	r0, #63
    mov	r5, sl
    ldrb	r5, [r5, #28]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    add	r4, r3, #1
    add	r5, r3, #2
.L_loop:
    strb	r6, [r4, #0]
    lsl	r0, r6, #24
    lsr	r0, r0, #24
    cmp	r0, #9
    bls	.L_skip_7
    add	r0, r6, #0
    sub	r0, #10
    strb	r0, [r5, #0]
    sub	r0, r6, r0
    strb	r0, [r4, #0]
.L_skip_7:
    bl	GetCursorPlace
    bl	GetCardAtPlace
    mov	r1, r9
    bl	LocationMatchesPickMask
    cmp	r0, #0
    beq	.L_skip_8
    b	.L_skip_9
.L_skip_8:
    mov	r0, sp
    ldrb	r0, [r0, #8]
    strb	r0, [r4, #0]
    mov	r1, sp
    ldrb	r1, [r1, #12]
    strb	r1, [r5, #0]
    add	r6, #1
    mov	r2, sl
    ldrb	r2, [r2, #27]
    lsr	r1, r2, #7
    movs	r0, #63
    mov	r3, sl
    ldrb	r3, [r3, #28]
    and	r0, r3
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_loop
    ldr	r2, =DuelFieldState
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r6, #0
    ldr	r0, =DUELIST_SIZE + Duelist_slots_used
    add	r0, sl
    ldrb	r0, [r0, #0]
    lsr	r1, r0, #7
    movs	r0, #63
    ldr	r4, =Duelist + DUELIST_SIZE + Duelist_deck_count
    ldrb	r4, [r4, #0]
    and	r0, r4
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    bge	.L_skip_6
    add	r4, r3, #1
    mov	r7, sl
    ldr	r5, =DUELIST_SIZE + Duelist_deck_count
    add	r5, r5, r7
    mov	r8, r5
    add	r5, r3, #3
.L_loop_2:
    strb	r6, [r4, #0]
    lsl	r0, r6, #24
    lsr	r0, r0, #24
    cmp	r0, #9
    bls	.L_skip_10
    add	r0, r6, #0
    sub	r0, #10
    strb	r0, [r5, #0]
    sub	r0, r6, r0
    strb	r0, [r4, #0]
.L_skip_10:
    bl	GetCursorPlace
    bl	GetCardAtPlace
    mov	r1, r9
    bl	LocationMatchesPickMask
    cmp	r0, #0
    beq	.L_skip_11
    b	.L_skip_12
.L_skip_11:
    mov	r0, sp
    ldrb	r0, [r0, #8]
    strb	r0, [r4, #0]
    mov	r1, sp
    ldrb	r1, [r1, #16]
    strb	r1, [r5, #0]
    add	r6, #1
    ldr	r2, =DUELIST_SIZE + Duelist_slots_used
    add	r0, r7, r2
    ldrb	r0, [r0, #0]
    lsr	r1, r0, #7
    movs	r0, #63
    mov	r3, r8
    ldrb	r3, [r3, #0]
    and	r0, r3
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_loop_2
    ldr	r2, =DuelFieldState
    b	.L_skip_6
    .ltorg
.L_skip_4:
    ldr	r7, =DuelFieldState
    add	r5, r7, #0
    add	r5, #40
    ldrb	r4, [r5, #0]
    mov	r8, r4
    add	r1, r4, r6
    strb	r1, [r5, #0]
    lsl	r0, r1, #24
    lsr	r0, r0, #24
    cmp	r0, #8
    bls	.L_skip_13
    add	r0, r1, #0
    sub	r0, #9
    strb	r0, [r5, #0]
.L_skip_13:
    bl	GetCursorPlace
    bl	GetCardAtPlace
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    movs	r1, #1
    neg	r1, r1
    cmp	r0, #255
    beq	.L_skip_14
    add	r1, r0, #0
.L_skip_14:
    add	r0, r1, #0
    mov	r1, r9
    bl	LocationMatchesPickMask
    cmp	r0, #0
    bne	.L_skip_15
    sub	r1, r4, r6
    strb	r1, [r5, #0]
    lsl	r0, r1, #24
    cmp	r0, #0
    bge	.L_skip_16
    add	r0, r1, #0
    add	r0, #9
    strb	r0, [r5, #0]
.L_skip_16:
    bl	GetCursorPlace
    bl	GetCardAtPlace
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    movs	r1, #1
    neg	r1, r1
    cmp	r0, #255
    beq	.L_skip_17
    add	r1, r0, #0
.L_skip_17:
    add	r0, r1, #0
    mov	r1, r9
    bl	LocationMatchesPickMask
    cmp	r0, #0
    bne	.L_skip_18
    mov	r4, r8
    strb	r4, [r5, #0]
    add	r6, #1
    add	r2, r7, #0
    cmp	r6, #4
    ble	.L_skip_4
.L_skip_6:
    ldr	r5, [sp, #24]
    cmp	r5, #0
    bne	.L_skip_19
    add	r1, r2, #0
    add	r1, #41
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #5
    bls	.L_skip_20
    strb	r5, [r1, #0]
.L_skip_20:
    ldr	r1, [sp, #20]
    add	r1, #1
    str	r1, [sp, #20]
    cmp	r1, #5
    bgt	.L_skip_19
    b	.L_loop_3
.L_skip_19:
    movs	r0, #6
    ldrb	r3, [r2, #3]
    and	r0, r3
    cmp	r0, #4
    bne	.L_skip_21
    add	r0, r2, #0
    add	r0, #41
    ldrb	r0, [r0, #0]
    bl	ScrollViewToRow
    lsl	r0, r0, #24
    lsr	r1, r0, #24
    cmp	r1, #0
    beq	.L_skip_21
    ldr	r0, =FieldView
    strb	r1, [r0, #6]
.L_skip_21:
    ldr	r4, [sp, #24]
    cmp	r4, #0
    bne	.L_skip_22
    b	.L_skip_23
.L_skip_22:
    ldr	r0, =DuelFieldState
    add	r1, r0, #0
    add	r1, #41
    ldrb	r1, [r1, #0]
    add	r2, r0, #0
    cmp	r1, #0
    beq	.L_skip_24
    cmp	r1, #5
    beq	.L_skip_25
    ldr	r5, [sp, #4]
    cmp	r1, r5
    bne	.L_skip_26
    add	r0, #40
    ldrb	r0, [r0, #0]
    ldr	r1, [sp, #0]
    cmp	r0, r1
    beq	.L_skip_23
    b	.L_skip_26
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_18:
    movs	r2, #1
    str	r2, [sp, #24]
    add	r2, r7, #0
    b	.L_skip_19
.L_skip_15:
    movs	r3, #1
    str	r3, [sp, #24]
    add	r2, r7, #0
    b	.L_skip_19
.L_skip_12:
    movs	r4, #1
    str	r4, [sp, #24]
    ldr	r2, =DuelFieldState
    b	.L_skip_19
    .ltorg
.L_skip_9:
    movs	r5, #1
    str	r5, [sp, #24]
    ldr	r2, =DuelFieldState
    b	.L_skip_19
    .ltorg
.L_skip_24:
    ldr	r0, [sp, #4]
    cmp	r1, r0
    bne	.L_skip_27
    add	r0, r2, #0
    add	r0, #42
    ldrb	r0, [r0, #0]
    ldr	r1, [sp, #8]
    cmp	r0, r1
    bne	.L_skip_27
    add	r0, r2, #0
    add	r0, #43
    ldrb	r0, [r0, #0]
    ldr	r3, [sp, #12]
    cmp	r0, r3
    beq	.L_skip_23
.L_skip_27:
    ldr	r0, =0x0000FFFD
    ldrh	r4, [r2, #4]
    and	r0, r4
    strh	r0, [r2, #4]
    movs	r0, #6
    ldrb	r2, [r2, #3]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_23
    ldr	r1, =PointingHandLayout0
    movs	r0, #3
    neg	r0, r0
    ldrb	r5, [r1, #0]
    and	r0, r5
    b	.L_skip_28
    .ltorg
.L_skip_25:
    ldr	r0, [sp, #4]
    cmp	r1, r0
    bne	.L_skip_29
    add	r0, r2, #0
    add	r0, #42
    ldrb	r0, [r0, #0]
    ldr	r1, [sp, #8]
    cmp	r0, r1
    bne	.L_skip_29
    add	r0, r2, #0
    add	r0, #44
    ldrb	r0, [r0, #0]
    ldr	r3, [sp, #16]
    cmp	r0, r3
    beq	.L_skip_23
.L_skip_29:
    ldr	r0, =0x0000FFFD
    ldrh	r4, [r2, #4]
    and	r0, r4
    strh	r0, [r2, #4]
    movs	r0, #6
    ldrb	r2, [r2, #3]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_23
    ldr	r1, =PointingHandLayout0
    movs	r0, #3
    neg	r0, r0
    ldrb	r5, [r1, #0]
    and	r0, r5
    b	.L_skip_28
    .ltorg
.L_skip_26:
    ldr	r0, =0x0000FFFD
    ldrh	r1, [r2, #4]
    and	r0, r1
    strh	r0, [r2, #4]
    movs	r0, #6
    ldrb	r2, [r2, #3]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_23
    ldr	r1, =PointingHandLayout0
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
.L_skip_28:
    strb	r0, [r1, #0]
.L_skip_23:
    add	sp, #28
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
