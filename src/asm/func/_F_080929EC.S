.file "_F_080929EC.S"
.thumb
F_080929EC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #52
    str	r0, [sp, #0]
    ldr	r0, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    str	r0, [sp, #4]
    ldr	r4, =DuelFieldState
    add	r0, r4, #0
    add	r0, #40
    ldrb	r0, [r0, #0]
    str	r0, [sp, #8]
    add	r5, r4, #0
    add	r5, #41
    ldrb	r2, [r5, #0]
    str	r2, [sp, #12]
    add	r0, r4, #0
    add	r0, #42
    ldrb	r0, [r0, #0]
    str	r0, [sp, #16]
    add	r0, r4, #0
    add	r0, #43
    ldrb	r0, [r0, #0]
    str	r0, [sp, #20]
    add	r0, r4, #0
    add	r0, #44
    ldrb	r0, [r0, #0]
    str	r0, [sp, #24]
    bl	GetCursorPlace
    bl	GetCardAtPlace
    add	r1, r0, #0
    movs	r3, #0
    str	r3, [sp, #32]
    movs	r7, #128
    lsl	r7, r7, #2
    add	r0, r7, #0
    movs	r7, #0
    ldrh	r2, [r4, #4]
    orr	r0, r2
    strh	r0, [r4, #4]
    movs	r0, #1
    neg	r0, r0
    cmp	r1, #255
    beq	.L_skip
    add	r0, r1, #0
.L_skip:
    ldr	r1, [sp, #0]
    bl	LocationMatchesPickMask
    cmp	r0, #0
    bne	.L_skip_2
    ldr	r0, [sp, #0]
    bl	F_0809269C
    bl	.L_F_0809364E
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop:
    movs	r3, #1
    str	r3, [sp, #32]
    ldr	r6, =DuelFieldState
    b	.L_skip_3
    .ltorg
.L_loop_3:
    movs	r4, #1
    str	r4, [sp, #32]
    ldr	r6, =DuelFieldState
    b	.L_skip_3
    .ltorg
.L_loop_5:
    movs	r5, #1
    str	r5, [sp, #32]
    b	.L_skip_3
.L_loop_6:
    movs	r7, #1
    str	r7, [sp, #32]
    b	.L_skip_3
.L_loop_8:
    movs	r0, #1
    str	r0, [sp, #32]
    ldr	r6, =DuelFieldState
    b	.L_skip_4
    .ltorg
.L_loop_10:
    movs	r1, #1
    str	r1, [sp, #32]
    ldr	r6, =DuelFieldState
    b	.L_skip_4
    .ltorg
.L_loop_12:
    movs	r2, #1
    str	r2, [sp, #32]
    b	.L_skip_4
.L_loop_13:
    movs	r3, #1
    str	r3, [sp, #32]
    b	.L_skip_4
.L_loop_15:
    movs	r4, #1
    str	r4, [sp, #32]
    ldr	r6, =DuelFieldState
    b	.L_skip_5
    .ltorg
.L_loop_17:
    movs	r5, #1
    str	r5, [sp, #32]
    ldr	r6, =DuelFieldState
    b	.L_skip_5
    .ltorg
.L_F_08092AD4:
    movs	r7, #1
    str	r7, [sp, #32]
    ldr	r6, =DuelFieldState
    bl	.L_F_08093548
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_08092AE4:
    movs	r0, #1
    str	r0, [sp, #32]
    ldr	r6, =DuelFieldState
    bl	.L_F_08093548
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #64
    ldr	r1, [sp, #4]
    and	r0, r1
    add	r6, r4, #0
    cmp	r0, #0
    bne	.L_skip_6
    b	.L_skip_3
.L_skip_6:
    ldrb	r0, [r5, #0]
    add	r0, #1
    strb	r0, [r5, #0]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #5
    bls	.L_skip_7
    strb	r7, [r5, #0]
.L_skip_7:
    movs	r2, #0
    str	r2, [sp, #28]
    ldr	r7, =Duelist
    ldr	r3, =DUELIST_SIZE + Duelist_deck_count
    add	r3, r3, r7
    mov	sl, r3
.L_loop_7:
    add	r2, r6, #0
    add	r2, #41
    ldrb	r0, [r2, #0]
    cmp	r0, #0
    beq	.L_skip_8
    cmp	r0, #5
    beq	.L_skip_9
    movs	r4, #0
    mov	r8, r4
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    movs	r5, #0
    mov	r8, r5
    ldrb	r0, [r7, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r3, [r7, #28]
    and	r0, r3
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r8, r0
    blt	.L_skip_11
    b	.L_skip_12
.L_skip_11:
    add	r4, r2, #1
    add	r5, r2, #2
.L_loop_2:
    mov	r0, r8
    strb	r0, [r4, #0]
    mov	r1, r8
    lsl	r0, r1, #24
    lsr	r0, r0, #24
    cmp	r0, #9
    bls	.L_skip_13
    mov	r0, r8
    sub	r0, #10
    strb	r0, [r5, #0]
    sub	r0, r1, r0
    strb	r0, [r4, #0]
.L_skip_13:
    bl	GetCursorPlace
    bl	GetCardAtPlace
    ldr	r1, [sp, #0]
    bl	LocationMatchesPickMask
    cmp	r0, #0
    beq	.L_skip_14
    b	.L_loop
.L_skip_14:
    mov	r2, sp
    ldrb	r2, [r2, #16]
    strb	r2, [r4, #0]
    mov	r3, sp
    ldrb	r3, [r3, #20]
    strb	r3, [r5, #0]
    movs	r0, #1
    add	r8, r0
    ldrb	r2, [r7, #27]
    lsr	r1, r2, #7
    movs	r0, #63
    ldrb	r3, [r7, #28]
    and	r0, r3
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r8, r0
    blt	.L_loop_2
    ldr	r6, =DuelFieldState
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    movs	r4, #0
    mov	r8, r4
    ldr	r5, =0x00002B23
    add	r0, r7, r5
    ldrb	r0, [r0, #0]
    lsr	r1, r0, #7
    movs	r0, #63
    mov	r3, sl
    ldrb	r3, [r3, #0]
    and	r0, r3
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r8, r0
    bge	.L_skip_12
    add	r4, r2, #1
    add	r6, r7, #0
    add	r5, #1
    add	r5, r5, r6
    mov	r9, r5
    add	r5, r2, #3
.L_loop_4:
    mov	r0, r8
    strb	r0, [r4, #0]
    mov	r1, r8
    lsl	r0, r1, #24
    lsr	r0, r0, #24
    cmp	r0, #9
    bls	.L_skip_15
    mov	r0, r8
    sub	r0, #10
    strb	r0, [r5, #0]
    sub	r0, r1, r0
    strb	r0, [r4, #0]
.L_skip_15:
    bl	GetCursorPlace
    bl	GetCardAtPlace
    ldr	r1, [sp, #0]
    bl	LocationMatchesPickMask
    cmp	r0, #0
    beq	.L_skip_16
    b	.L_loop_3
.L_skip_16:
    mov	r2, sp
    ldrb	r2, [r2, #16]
    strb	r2, [r4, #0]
    mov	r3, sp
    ldrb	r3, [r3, #24]
    strb	r3, [r5, #0]
    movs	r0, #1
    add	r8, r0
    ldr	r1, =0x00002B23
    add	r0, r6, r1
    ldrb	r0, [r0, #0]
    lsr	r1, r0, #7
    movs	r0, #63
    mov	r2, r9
    ldrb	r2, [r2, #0]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r8, r0
    blt	.L_loop_4
    ldr	r6, =DuelFieldState
    b	.L_skip_12
    .ltorg
.L_skip_10:
    ldr	r6, =DuelFieldState
    add	r4, r6, #0
    add	r4, #40
    ldrb	r5, [r4, #0]
    mov	r3, r8
    add	r1, r5, r3
    strb	r1, [r4, #0]
    lsl	r0, r1, #24
    lsr	r0, r0, #24
    cmp	r0, #8
    bls	.L_skip_17
    add	r0, r1, #0
    sub	r0, #9
    strb	r0, [r4, #0]
.L_skip_17:
    bl	GetCursorPlace
    bl	GetCardAtPlace
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    movs	r1, #1
    neg	r1, r1
    cmp	r0, #255
    beq	.L_skip_18
    add	r1, r0, #0
.L_skip_18:
    add	r0, r1, #0
    ldr	r1, [sp, #0]
    bl	LocationMatchesPickMask
    cmp	r0, #0
    beq	.L_skip_19
    b	.L_loop_5
.L_skip_19:
    mov	r0, r8
    sub	r1, r5, r0
    strb	r1, [r4, #0]
    lsl	r0, r1, #24
    cmp	r0, #0
    bge	.L_skip_20
    add	r0, r1, #0
    add	r0, #9
    strb	r0, [r4, #0]
.L_skip_20:
    bl	GetCursorPlace
    bl	GetCardAtPlace
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    movs	r1, #1
    neg	r1, r1
    cmp	r0, #255
    beq	.L_skip_21
    add	r1, r0, #0
.L_skip_21:
    add	r0, r1, #0
    ldr	r1, [sp, #0]
    bl	LocationMatchesPickMask
    cmp	r0, #0
    beq	.L_skip_22
    b	.L_loop_6
.L_skip_22:
    strb	r5, [r4, #0]
    movs	r1, #1
    add	r8, r1
    mov	r2, r8
    cmp	r2, #4
    ble	.L_skip_10
.L_skip_12:
    ldr	r3, [sp, #32]
    cmp	r3, #0
    bne	.L_skip_3
    add	r1, r6, #0
    add	r1, #41
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #5
    bls	.L_skip_23
    strb	r3, [r1, #0]
.L_skip_23:
    ldr	r5, [sp, #28]
    add	r5, #1
    str	r5, [sp, #28]
    cmp	r5, #5
    bgt	.L_skip_3
    b	.L_loop_7
.L_skip_3:
    movs	r0, #128
    ldr	r7, [sp, #4]
    and	r0, r7
    cmp	r0, #0
    bne	.L_skip_24
    b	.L_skip_4
.L_skip_24:
    add	r1, r6, #0
    add	r1, #41
    ldrb	r0, [r1, #0]
    sub	r0, #1
    strb	r0, [r1, #0]
    lsl	r0, r0, #24
    cmp	r0, #0
    bge	.L_skip_25
    movs	r0, #5
    strb	r0, [r1, #0]
.L_skip_25:
    movs	r0, #0
    str	r0, [sp, #28]
    ldr	r7, =Duelist
    ldr	r1, =DUELIST_SIZE + Duelist_deck_count
    add	r1, r1, r7
    mov	sl, r1
.L_loop_14:
    add	r2, r6, #0
    add	r2, #41
    ldrb	r0, [r2, #0]
    cmp	r0, #0
    beq	.L_skip_26
    cmp	r0, #5
    beq	.L_skip_27
    movs	r2, #0
    mov	r8, r2
    b	.L_skip_28
    .ltorg
.L_skip_26:
    movs	r3, #0
    mov	r8, r3
    ldrb	r4, [r7, #27]
    lsr	r1, r4, #7
    movs	r0, #63
    ldrb	r5, [r7, #28]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r8, r0
    blt	.L_skip_29
    b	.L_skip_30
.L_skip_29:
    add	r4, r2, #1
    add	r5, r2, #2
.L_loop_9:
    mov	r0, r8
    strb	r0, [r4, #0]
    mov	r1, r8
    lsl	r0, r1, #24
    lsr	r0, r0, #24
    cmp	r0, #9
    bls	.L_skip_31
    mov	r0, r8
    sub	r0, #10
    strb	r0, [r5, #0]
    sub	r0, r1, r0
    strb	r0, [r4, #0]
.L_skip_31:
    bl	GetCursorPlace
    bl	GetCardAtPlace
    ldr	r1, [sp, #0]
    bl	LocationMatchesPickMask
    cmp	r0, #0
    beq	.L_skip_32
    b	.L_loop_8
.L_skip_32:
    mov	r2, sp
    ldrb	r2, [r2, #16]
    strb	r2, [r4, #0]
    mov	r3, sp
    ldrb	r3, [r3, #20]
    strb	r3, [r5, #0]
    movs	r0, #1
    add	r8, r0
    ldrb	r2, [r7, #27]
    lsr	r1, r2, #7
    movs	r0, #63
    ldrb	r3, [r7, #28]
    and	r0, r3
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r8, r0
    blt	.L_loop_9
    ldr	r6, =DuelFieldState
    b	.L_skip_30
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_27:
    movs	r4, #0
    mov	r8, r4
    ldr	r5, =0x00002B23
    add	r0, r7, r5
    ldrb	r0, [r0, #0]
    lsr	r1, r0, #7
    movs	r0, #63
    mov	r3, sl
    ldrb	r3, [r3, #0]
    and	r0, r3
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r8, r0
    bge	.L_skip_30
    add	r4, r2, #1
    add	r6, r7, #0
    add	r5, #1
    add	r5, r5, r6
    mov	r9, r5
    add	r5, r2, #3
.L_loop_11:
    mov	r0, r8
    strb	r0, [r4, #0]
    mov	r1, r8
    lsl	r0, r1, #24
    lsr	r0, r0, #24
    cmp	r0, #9
    bls	.L_skip_33
    mov	r0, r8
    sub	r0, #10
    strb	r0, [r5, #0]
    sub	r0, r1, r0
    strb	r0, [r4, #0]
.L_skip_33:
    bl	GetCursorPlace
    bl	GetCardAtPlace
    ldr	r1, [sp, #0]
    bl	LocationMatchesPickMask
    cmp	r0, #0
    beq	.L_skip_34
    b	.L_loop_10
.L_skip_34:
    mov	r2, sp
    ldrb	r2, [r2, #16]
    strb	r2, [r4, #0]
    mov	r3, sp
    ldrb	r3, [r3, #24]
    strb	r3, [r5, #0]
    movs	r0, #1
    add	r8, r0
    ldr	r1, =0x00002B23
    add	r0, r6, r1
    ldrb	r0, [r0, #0]
    lsr	r1, r0, #7
    movs	r0, #63
    mov	r2, r9
    ldrb	r2, [r2, #0]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r8, r0
    blt	.L_loop_11
    ldr	r6, =DuelFieldState
    b	.L_skip_30
    .ltorg
.L_skip_28:
    ldr	r6, =DuelFieldState
    add	r4, r6, #0
    add	r4, #40
    ldrb	r5, [r4, #0]
    mov	r3, r8
    add	r1, r5, r3
    strb	r1, [r4, #0]
    lsl	r0, r1, #24
    lsr	r0, r0, #24
    cmp	r0, #8
    bls	.L_skip_35
    add	r0, r1, #0
    sub	r0, #9
    strb	r0, [r4, #0]
.L_skip_35:
    bl	GetCursorPlace
    bl	GetCardAtPlace
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    movs	r1, #1
    neg	r1, r1
    cmp	r0, #255
    beq	.L_skip_36
    add	r1, r0, #0
.L_skip_36:
    add	r0, r1, #0
    ldr	r1, [sp, #0]
    bl	LocationMatchesPickMask
    cmp	r0, #0
    beq	.L_skip_37
    b	.L_loop_12
.L_skip_37:
    mov	r0, r8
    sub	r1, r5, r0
    strb	r1, [r4, #0]
    lsl	r0, r1, #24
    cmp	r0, #0
    bge	.L_skip_38
    add	r0, r1, #0
    add	r0, #9
    strb	r0, [r4, #0]
.L_skip_38:
    bl	GetCursorPlace
    bl	GetCardAtPlace
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    movs	r1, #1
    neg	r1, r1
    cmp	r0, #255
    beq	.L_skip_39
    add	r1, r0, #0
.L_skip_39:
    add	r0, r1, #0
    ldr	r1, [sp, #0]
    bl	LocationMatchesPickMask
    cmp	r0, #0
    beq	.L_skip_40
    b	.L_loop_13
.L_skip_40:
    strb	r5, [r4, #0]
    movs	r1, #1
    add	r8, r1
    mov	r2, r8
    cmp	r2, #4
    ble	.L_skip_28
.L_skip_30:
    ldr	r3, [sp, #32]
    cmp	r3, #0
    bne	.L_skip_4
    add	r1, r6, #0
    add	r1, #41
    ldrb	r0, [r1, #0]
    sub	r0, #1
    strb	r0, [r1, #0]
    lsl	r0, r0, #24
    cmp	r0, #0
    bge	.L_skip_41
    movs	r0, #5
    strb	r0, [r1, #0]
.L_skip_41:
    ldr	r4, [sp, #28]
    add	r4, #1
    str	r4, [sp, #28]
    cmp	r4, #5
    bgt	.L_skip_4
    b	.L_loop_14
.L_skip_4:
    movs	r0, #32
    ldr	r5, [sp, #4]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_42
    b	.L_skip_5
.L_skip_42:
    movs	r7, #0
    str	r7, [sp, #28]
    ldr	r0, =DuelFieldState
    mov	r9, r0
.L_loop_20:
    mov	r4, r9
    add	r4, #41
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    beq	.L_skip_43
    cmp	r0, #5
    bne	.L_skip_44
    b	.L_skip_45
.L_skip_44:
    cmp	r0, #2
    bne	.L_skip_46
    b	.L_skip_47
.L_skip_46:
    cmp	r0, #3
    beq	.L_skip_48
    b	.L_skip_49
.L_skip_48:
    b	.L_skip_50
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_43:
    add	r0, r6, #0
    add	r0, #42
    ldrb	r0, [r0, #0]
    str	r0, [sp, #36]
    add	r0, r6, #0
    add	r0, #43
    ldrb	r0, [r0, #0]
    str	r0, [sp, #40]
    movs	r1, #0
    mov	r8, r1
    ldr	r2, =Duelist
    ldrb	r2, [r2, #27]
    lsr	r1, r2, #7
    movs	r0, #63
    ldr	r3, =Duelist
    ldrb	r3, [r3, #28]
    and	r0, r3
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r8, r0
    bge	.L_skip_51
    ldr	r7, =Duelist
    movs	r5, #63
    mov	sl, r5
    add	r6, r4, #0
    sub	r6, #41
.L_loop_16:
    ldrb	r0, [r7, #27]
    lsr	r5, r0, #7
    mov	r0, sl
    ldrb	r1, [r7, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r5
    cmp	r0, #10
    bls	.L_skip_52
    ldr	r2, =DuelFieldState
    add	r4, r2, #0
    add	r4, #42
    ldrb	r1, [r4, #0]
    sub	r0, r1, #1
    strb	r0, [r4, #0]
    movs	r3, #255
    lsl	r0, r0, #24
    cmp	r0, #0
    bge	.L_skip_53
    add	r2, #43
    ldrb	r0, [r2, #0]
    sub	r0, #1
    strb	r0, [r2, #0]
    and	r0, r3
    lsl	r0, r0, #24
    cmp	r0, #0
    bge	.L_skip_54
    mov	r0, sl
    ldrb	r3, [r7, #28]
    and	r0, r3
    lsl	r0, r0, #1
    orr	r0, r5
    sub	r0, #10
    strb	r0, [r2, #0]
    movs	r0, #9
    strb	r0, [r4, #0]
    b	.L_skip_53
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_54:
    strb	r1, [r4, #0]
    b	.L_skip_53
.L_skip_52:
    mov	r1, r9
    add	r1, #42
    ldrb	r0, [r1, #0]
    sub	r0, #1
    strb	r0, [r1, #0]
    movs	r4, #255
    and	r0, r4
    lsl	r0, r0, #24
    cmp	r0, #0
    bge	.L_skip_53
    mov	r0, sl
    ldrb	r2, [r7, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r5
    sub	r0, #1
    strb	r0, [r1, #0]
.L_skip_53:
    bl	GetCursorPlace
    bl	GetCardAtPlace
    ldr	r1, [sp, #0]
    bl	LocationMatchesPickMask
    cmp	r0, #0
    beq	.L_skip_55
    b	.L_loop_15
.L_skip_55:
    movs	r3, #1
    add	r8, r3
    ldr	r4, =Duelist
    ldrb	r4, [r4, #27]
    lsr	r1, r4, #7
    mov	r0, sl
    ldr	r5, =Duelist
    ldrb	r5, [r5, #28]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r8, r0
    blt	.L_loop_16
.L_skip_51:
    ldr	r7, [sp, #32]
    cmp	r7, #0
    beq	.L_skip_56
    b	.L_skip_5
.L_skip_56:
    mov	r0, r9
    add	r0, #42
    add	r1, sp, #36
    ldrb	r1, [r1, #0]
    strb	r1, [r0, #0]
    add	r0, #1
    add	r2, sp, #40
    ldrb	r2, [r2, #0]
    strb	r2, [r0, #0]
    b	.L_skip_57
    .ltorg
.L_skip_45:
    mov	r0, r9
    add	r0, #42
    ldrb	r0, [r0, #0]
    str	r0, [sp, #36]
    mov	r0, r9
    add	r0, #44
    ldrb	r0, [r0, #0]
    str	r0, [sp, #40]
    movs	r3, #0
    mov	r8, r3
    ldr	r5, =Duelist
    ldr	r7, =DUELIST_SIZE + Duelist_slots_used
    add	r3, r5, r7
    ldrb	r0, [r3, #0]
    lsr	r1, r0, #7
    add	r7, #1
    add	r2, r5, r7
    movs	r0, #63
    ldrb	r5, [r2, #0]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r8, r0
    bge	.L_skip_58
    mov	sl, r2
    add	r6, r4, #0
    sub	r6, #41
.L_loop_18:
    ldr	r7, =Duelist + DUELIST_SIZE + Duelist_slots_used
    ldrb	r7, [r7, #0]
    lsr	r5, r7, #7
    movs	r0, #63
    mov	r1, sl
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r5
    cmp	r0, #10
    bls	.L_skip_59
    ldr	r1, =DuelFieldState
    movs	r2, #42
    add	r2, r2, r1
    mov	ip, r2
    ldrb	r4, [r2, #0]
    add	r0, r4, #1
    strb	r0, [r2, #0]
    movs	r2, #255
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #9
    bls	.L_skip_60
    add	r3, r1, #0
    add	r3, #44
    ldrb	r1, [r3, #0]
    add	r1, #1
    strb	r1, [r3, #0]
    and	r1, r2
    movs	r0, #63
    mov	r7, sl
    ldrb	r7, [r7, #0]
    and	r0, r7
    lsl	r0, r0, #1
    orr	r0, r5
    sub	r0, #10
    cmp	r1, r0
    ble	.L_skip_61
    movs	r0, #0
    strb	r0, [r3, #0]
    mov	r1, ip
    strb	r0, [r1, #0]
    b	.L_skip_60
    .ltorg
.L_skip_61:
    mov	r2, ip
    strb	r4, [r2, #0]
    b	.L_skip_60
.L_skip_59:
    mov	r2, r9
    add	r2, #42
    ldrb	r1, [r2, #0]
    add	r1, #1
    movs	r3, #0
    strb	r1, [r2, #0]
    movs	r0, #63
    mov	r4, sl
    ldrb	r4, [r4, #0]
    and	r0, r4
    lsl	r0, r0, #1
    movs	r7, #255
    and	r1, r7
    orr	r0, r5
    cmp	r1, r0
    bcc	.L_skip_60
    strb	r3, [r2, #0]
.L_skip_60:
    bl	GetCursorPlace
    bl	GetCardAtPlace
    ldr	r1, [sp, #0]
    bl	LocationMatchesPickMask
    cmp	r0, #0
    beq	.L_skip_62
    b	.L_loop_17
.L_skip_62:
    movs	r0, #1
    add	r8, r0
    ldr	r2, =Duelist + DUELIST_SIZE + Duelist_slots_used
    ldrb	r2, [r2, #0]
    lsr	r1, r2, #7
    movs	r0, #63
    mov	r3, sl
    ldrb	r3, [r3, #0]
    and	r0, r3
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r8, r0
    blt	.L_loop_18
.L_skip_58:
    ldr	r4, [sp, #32]
    cmp	r4, #0
    beq	.L_skip_63
    b	.L_skip_5
.L_skip_63:
    mov	r0, r9
    add	r0, #42
    add	r5, sp, #36
    ldrb	r5, [r5, #0]
    strb	r5, [r0, #0]
    add	r0, #2
    add	r7, sp, #40
    ldrb	r7, [r7, #0]
    strb	r7, [r0, #0]
    b	.L_skip_57
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_50:
    add	r1, r6, #0
    add	r1, #40
    ldrb	r0, [r1, #0]
    sub	r0, #1
    strb	r0, [r1, #0]
    movs	r2, #255
    and	r0, r2
    lsl	r0, r0, #24
    cmp	r0, #0
    bge	.L_skip_64
    b	.L_skip_65
.L_skip_47:
    mov	r1, r9
    add	r1, #40
    ldrb	r0, [r1, #0]
    sub	r0, #1
    strb	r0, [r1, #0]
    movs	r3, #255
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_64
    movs	r0, #8
    b	.L_skip_66
.L_skip_49:
    add	r1, r6, #0
    add	r1, #40
    ldrb	r0, [r1, #0]
    sub	r0, #1
    strb	r0, [r1, #0]
    movs	r4, #255
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_64
.L_skip_65:
    movs	r0, #7
.L_skip_66:
    strb	r0, [r1, #0]
.L_skip_64:
    movs	r5, #0
    mov	r8, r5
    movs	r4, #255
    b	.L_skip_67
.L_loop_19:
    ldr	r0, =DuelFieldState
    add	r1, r0, #0
    add	r1, #41
    ldrb	r1, [r1, #0]
    add	r6, r0, #0
    cmp	r1, #2
    beq	.L_skip_68
    cmp	r1, #3
    bne	.L_skip_69
    add	r1, r6, #0
    add	r1, #40
    ldrb	r0, [r1, #0]
    sub	r0, #1
    strb	r0, [r1, #0]
    and	r0, r4
    lsl	r0, r0, #24
    cmp	r0, #0
    bge	.L_skip_70
    b	.L_skip_71
    .ltorg
.L_skip_68:
    add	r1, r6, #0
    add	r1, #40
    ldrb	r0, [r1, #0]
    sub	r0, #1
    strb	r0, [r1, #0]
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_70
    movs	r0, #8
    b	.L_skip_72
.L_skip_69:
    add	r1, r6, #0
    add	r1, #40
    ldrb	r0, [r1, #0]
    sub	r0, #1
    strb	r0, [r1, #0]
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_70
.L_skip_71:
    movs	r0, #7
.L_skip_72:
    strb	r0, [r1, #0]
.L_skip_70:
    movs	r7, #1
    add	r8, r7
.L_skip_67:
    mov	r0, r8
    cmp	r0, #8
    bgt	.L_skip_57
    bl	GetCursorPlace
    bl	GetCardAtPlace
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    movs	r1, #1
    neg	r1, r1
    cmp	r0, #255
    beq	.L_skip_73
    add	r1, r0, #0
.L_skip_73:
    add	r0, r1, #0
    ldr	r1, [sp, #0]
    bl	LocationMatchesPickMask
    cmp	r0, #0
    beq	.L_loop_19
    movs	r1, #1
    str	r1, [sp, #32]
    ldr	r6, =DuelFieldState
.L_skip_57:
    ldr	r2, [sp, #32]
    cmp	r2, #0
    bne	.L_skip_5
    add	r1, r6, #0
    add	r1, #41
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    movs	r3, #255
    and	r0, r3
    cmp	r0, #5
    bls	.L_skip_74
    strb	r2, [r1, #0]
.L_skip_74:
    ldr	r5, [sp, #28]
    add	r5, #1
    str	r5, [sp, #28]
    cmp	r5, #5
    bgt	.L_skip_5
    b	.L_loop_20
.L_skip_5:
    movs	r0, #16
    ldr	r7, [sp, #4]
    and	r7, r0
    cmp	r7, #0
    bne	.L_skip_75
    b	.L_F_08093548
.L_skip_75:
    movs	r0, #0
    str	r0, [sp, #28]
    ldr	r1, =DuelFieldState
    mov	r9, r1
.L_loop_24:
    mov	r4, r9
    add	r4, #41
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    beq	.L_skip_76
    cmp	r0, #5
    bne	.L_skip_77
    b	.L_skip_78
.L_skip_77:
    cmp	r0, #2
    bne	.L_skip_79
    b	.L_skip_80
.L_skip_79:
    cmp	r0, #3
    beq	.L_skip_81
    b	.L_skip_82
.L_skip_81:
    b	.L_skip_83
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_76:
    add	r0, r6, #0
    add	r0, #42
    ldrb	r0, [r0, #0]
    str	r0, [sp, #44]
    add	r0, r6, #0
    add	r0, #43
    ldrb	r0, [r0, #0]
    str	r0, [sp, #48]
    movs	r2, #0
    mov	r8, r2
    ldr	r3, =Duelist
    ldrb	r5, [r3, #27]
    lsr	r1, r5, #7
    movs	r0, #63
    ldrb	r7, [r3, #28]
    and	r0, r7
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r8, r0
    bge	.L_skip_84
    movs	r0, #63
    mov	sl, r0
    add	r6, r4, #0
    sub	r6, #41
.L_loop_21:
    ldr	r1, =Duelist
    ldrb	r1, [r1, #27]
    lsr	r5, r1, #7
    mov	r0, sl
    ldr	r2, =Duelist
    ldrb	r2, [r2, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r5
    cmp	r0, #10
    bls	.L_skip_85
    ldr	r1, =DuelFieldState
    movs	r3, #42
    add	r3, r3, r1
    mov	ip, r3
    ldrb	r4, [r3, #0]
    add	r0, r4, #1
    strb	r0, [r3, #0]
    movs	r2, #255
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #9
    bls	.L_skip_86
    add	r3, r1, #0
    add	r3, #43
    ldrb	r1, [r3, #0]
    add	r1, #1
    strb	r1, [r3, #0]
    and	r1, r2
    mov	r0, sl
    ldr	r7, =Duelist
    ldrb	r7, [r7, #28]
    and	r0, r7
    lsl	r0, r0, #1
    orr	r0, r5
    sub	r0, #10
    cmp	r1, r0
    ble	.L_skip_87
    movs	r0, #0
    strb	r0, [r3, #0]
    mov	r1, ip
    strb	r0, [r1, #0]
    b	.L_skip_86
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_87:
    mov	r2, ip
    strb	r4, [r2, #0]
    b	.L_skip_86
.L_skip_85:
    mov	r4, r9
    add	r4, #42
    ldrb	r0, [r4, #0]
    add	r0, #1
    movs	r5, #0
    strb	r0, [r4, #0]
    ldrb	r7, [r3, #27]
    lsr	r2, r7, #7
    mov	r1, sl
    ldrb	r3, [r3, #28]
    and	r1, r3
    lsl	r1, r1, #1
    movs	r3, #255
    and	r0, r3
    orr	r1, r2
    cmp	r0, r1
    bcc	.L_skip_86
    strb	r5, [r4, #0]
.L_skip_86:
    bl	GetCursorPlace
    bl	GetCardAtPlace
    ldr	r1, [sp, #0]
    bl	LocationMatchesPickMask
    cmp	r0, #0
    beq	.L_skip_88
    bl	.L_F_08092AD4
.L_skip_88:
    movs	r4, #1
    add	r8, r4
    ldr	r3, =Duelist
    ldrb	r5, [r3, #27]
    lsr	r1, r5, #7
    mov	r0, sl
    ldrb	r7, [r3, #28]
    and	r0, r7
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r8, r0
    blt	.L_loop_21
.L_skip_84:
    ldr	r0, [sp, #32]
    cmp	r0, #0
    beq	.L_skip_89
    b	.L_F_08093548
.L_skip_89:
    mov	r0, r9
    add	r0, #42
    add	r1, sp, #44
    ldrb	r1, [r1, #0]
    strb	r1, [r0, #0]
    add	r0, #1
    b	.L_skip_90
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_78:
    mov	r0, r9
    add	r0, #42
    ldrb	r0, [r0, #0]
    str	r0, [sp, #44]
    mov	r0, r9
    add	r0, #44
    ldrb	r0, [r0, #0]
    str	r0, [sp, #48]
    movs	r3, #0
    mov	r8, r3
    ldr	r5, =Duelist
    ldr	r7, =DUELIST_SIZE + Duelist_slots_used
    add	r3, r5, r7
    ldrb	r0, [r3, #0]
    lsr	r1, r0, #7
    add	r7, #1
    add	r2, r5, r7
    movs	r0, #63
    ldrb	r5, [r2, #0]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r8, r0
    bge	.L_skip_91
    add	r7, r2, #0
    movs	r0, #63
    mov	sl, r0
    add	r6, r4, #0
    sub	r6, #41
.L_loop_22:
    ldr	r1, =Duelist + DUELIST_SIZE + Duelist_slots_used
    ldrb	r1, [r1, #0]
    lsr	r5, r1, #7
    mov	r0, sl
    ldrb	r2, [r7, #0]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r5
    cmp	r0, #10
    bls	.L_skip_92
    ldr	r2, =DuelFieldState
    add	r4, r2, #0
    add	r4, #42
    ldrb	r1, [r4, #0]
    sub	r0, r1, #1
    strb	r0, [r4, #0]
    movs	r3, #255
    lsl	r0, r0, #24
    cmp	r0, #0
    bge	.L_skip_93
    add	r2, #44
    ldrb	r0, [r2, #0]
    sub	r0, #1
    strb	r0, [r2, #0]
    and	r0, r3
    lsl	r0, r0, #24
    cmp	r0, #0
    bge	.L_skip_94
    mov	r0, sl
    ldrb	r3, [r7, #0]
    and	r0, r3
    lsl	r0, r0, #1
    orr	r0, r5
    sub	r0, #10
    strb	r0, [r2, #0]
    movs	r0, #9
    strb	r0, [r4, #0]
    b	.L_skip_93
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_94:
    strb	r1, [r4, #0]
    b	.L_skip_93
.L_skip_92:
    mov	r1, r9
    add	r1, #42
    ldrb	r0, [r1, #0]
    sub	r0, #1
    strb	r0, [r1, #0]
    movs	r4, #255
    and	r0, r4
    lsl	r0, r0, #24
    cmp	r0, #0
    bge	.L_skip_93
    mov	r0, sl
    ldrb	r2, [r7, #0]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r5
    sub	r0, #1
    strb	r0, [r1, #0]
.L_skip_93:
    bl	GetCursorPlace
    bl	GetCardAtPlace
    ldr	r1, [sp, #0]
    bl	LocationMatchesPickMask
    cmp	r0, #0
    beq	.L_skip_95
    bl	.L_F_08092AE4
.L_skip_95:
    movs	r3, #1
    add	r8, r3
    ldr	r4, =Duelist + DUELIST_SIZE + Duelist_slots_used
    ldrb	r4, [r4, #0]
    lsr	r1, r4, #7
    mov	r0, sl
    ldrb	r5, [r7, #0]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r8, r0
    blt	.L_loop_22
.L_skip_91:
    ldr	r7, [sp, #32]
    cmp	r7, #0
    beq	.L_skip_96
    b	.L_F_08093548
.L_skip_96:
    mov	r0, r9
    add	r0, #42
    add	r1, sp, #44
    ldrb	r1, [r1, #0]
    strb	r1, [r0, #0]
    add	r0, #2
.L_skip_90:
    add	r2, sp, #48
    ldrb	r2, [r2, #0]
    strb	r2, [r0, #0]
    b	.L_skip_97
    .ltorg
.L_skip_83:
    add	r1, r6, #0
    add	r1, #40
    ldrb	r0, [r1, #0]
    add	r0, #1
    movs	r2, #0
    strb	r0, [r1, #0]
    movs	r3, #255
    and	r0, r3
    cmp	r0, #7
    bls	.L_skip_98
    strb	r2, [r1, #0]
    b	.L_skip_98
.L_skip_80:
    mov	r1, r9
    add	r1, #40
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    movs	r4, #255
    and	r0, r4
    cmp	r0, #8
    bls	.L_skip_98
    b	.L_skip_99
.L_skip_82:
    add	r1, r6, #0
    add	r1, #40
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    movs	r5, #255
    and	r0, r5
    cmp	r0, #7
    bls	.L_skip_98
.L_skip_99:
    movs	r0, #1
    strb	r0, [r1, #0]
.L_skip_98:
    movs	r7, #0
    mov	r8, r7
    movs	r4, #255
    b	.L_skip_100
.L_loop_23:
    ldr	r0, =DuelFieldState
    add	r1, r0, #0
    add	r1, #41
    ldrb	r1, [r1, #0]
    add	r6, r0, #0
    cmp	r1, #2
    beq	.L_skip_101
    cmp	r1, #3
    bne	.L_skip_102
    add	r1, r6, #0
    add	r1, #40
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    and	r0, r4
    cmp	r0, #7
    bls	.L_skip_103
    strb	r2, [r1, #0]
    b	.L_skip_103
    .ltorg
.L_skip_101:
    add	r1, r6, #0
    add	r1, #40
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    and	r0, r4
    cmp	r0, #8
    bls	.L_skip_103
    b	.L_skip_104
.L_skip_102:
    add	r1, r6, #0
    add	r1, #40
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    and	r0, r4
    cmp	r0, #7
    bls	.L_skip_103
.L_skip_104:
    movs	r0, #1
    strb	r0, [r1, #0]
.L_skip_103:
    movs	r0, #1
    add	r8, r0
.L_skip_100:
    mov	r1, r8
    cmp	r1, #8
    bgt	.L_skip_97
    bl	GetCursorPlace
    bl	GetCardAtPlace
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    movs	r1, #1
    neg	r1, r1
    cmp	r0, #255
    beq	.L_skip_105
    add	r1, r0, #0
.L_skip_105:
    add	r0, r1, #0
    ldr	r1, [sp, #0]
    bl	LocationMatchesPickMask
    add	r2, r0, #0
    cmp	r2, #0
    beq	.L_loop_23
    movs	r2, #1
    str	r2, [sp, #32]
    ldr	r6, =DuelFieldState
.L_skip_97:
    ldr	r3, [sp, #32]
    cmp	r3, #0
    bne	.L_F_08093548
    add	r1, r6, #0
    add	r1, #41
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    movs	r4, #255
    and	r0, r4
    cmp	r0, #5
    bls	.L_skip_106
    strb	r3, [r1, #0]
.L_skip_106:
    ldr	r7, [sp, #28]
    add	r7, #1
    str	r7, [sp, #28]
    cmp	r7, #5
    bgt	.L_F_08093548
    b	.L_loop_24
.L_F_08093548:
    add	r0, r6, #0
    add	r0, #41
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_107
    cmp	r0, #5
    beq	.L_skip_108
    ldr	r1, [sp, #32]
    cmp	r1, #0
    beq	.L_skip_109
    add	r1, r6, #0
    ldr	r2, [sp, #12]
    cmp	r0, r2
    bne	.L_skip_110
    b	.L_skip_111
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_107:
    ldr	r3, [sp, #32]
    cmp	r3, #0
    beq	.L_skip_109
    ldr	r4, [sp, #12]
    cmp	r0, r4
    bne	.L_skip_112
    add	r0, r6, #0
    add	r0, #42
    ldrb	r0, [r0, #0]
    ldr	r5, [sp, #16]
    cmp	r0, r5
    bne	.L_skip_112
    add	r0, r6, #0
    add	r0, #43
    ldrb	r0, [r0, #0]
    ldr	r7, [sp, #20]
    cmp	r0, r7
    beq	.L_skip_109
.L_skip_112:
    ldr	r0, =0x0000FFFD
    ldrh	r1, [r6, #4]
    and	r0, r1
    strh	r0, [r6, #4]
    movs	r0, #6
    ldrb	r2, [r6, #3]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_109
    ldr	r1, =PointingHandLayout0
    movs	r0, #3
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    b	.L_skip_113
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_108:
    ldr	r4, [sp, #32]
    cmp	r4, #0
    beq	.L_skip_109
    ldr	r5, [sp, #12]
    cmp	r0, r5
    bne	.L_skip_114
    add	r0, r6, #0
    add	r0, #42
    ldrb	r0, [r0, #0]
    ldr	r7, [sp, #16]
    cmp	r0, r7
    bne	.L_skip_114
    add	r0, r6, #0
    add	r0, #44
    ldrb	r0, [r0, #0]
    ldr	r1, [sp, #24]
    cmp	r0, r1
    beq	.L_skip_109
.L_skip_114:
    ldr	r0, =0x0000FFFD
    ldrh	r2, [r6, #4]
    and	r0, r2
    strh	r0, [r6, #4]
    movs	r0, #6
    ldrb	r3, [r6, #3]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_109
    ldr	r1, =PointingHandLayout0
    movs	r0, #3
    neg	r0, r0
    ldrb	r4, [r1, #0]
    and	r0, r4
    b	.L_skip_113
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_111:
    add	r0, r1, #0
    add	r0, #40
    ldrb	r0, [r0, #0]
    ldr	r5, [sp, #8]
    cmp	r0, r5
    beq	.L_skip_109
.L_skip_110:
    ldr	r0, =0x0000FFFD
    ldrh	r7, [r1, #4]
    and	r0, r7
    strh	r0, [r1, #4]
    movs	r0, #6
    ldrb	r1, [r1, #3]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_109
    ldr	r1, =PointingHandLayout0
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
.L_skip_113:
    strb	r0, [r1, #0]
.L_skip_109:
    movs	r0, #6
    ldrb	r3, [r6, #3]
    and	r0, r3
    cmp	r0, #4
    bne	.L_F_0809364E
    add	r0, r6, #0
    add	r0, #41
    ldrb	r0, [r0, #0]
    bl	ScrollViewToRow
    lsl	r0, r0, #24
    lsr	r1, r0, #24
    cmp	r1, #0
    beq	.L_F_0809364E
    ldr	r0, =FieldView
    strb	r1, [r0, #6]
.L_F_0809364E:
    add	sp, #52
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
