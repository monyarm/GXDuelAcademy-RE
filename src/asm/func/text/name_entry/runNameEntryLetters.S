.file "runNameEntryLetters.S"
.thumb
RunNameEntryLetters:
    push	{r4, r5, r6, r7, lr}
    ldr	r0, =ScreenWork
    ldrh	r0, [r0, #0]
    lsl	r2, r0, #21
    lsr	r1, r2, #28
    movs	r0, #1
    lsl	r0, r1
    movs	r3, #9
    neg	r3, r3
    add	r1, r3, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    movs	r0, #0
    lsr	r2, r2, #28
    cmp	r2, #5
    bls	.L_skip
    movs	r0, #1
.L_skip:
    add	r5, r0, #0
    movs	r1, #0
    movs	r7, #10
    cmp	r5, #0
    beq	.L_skip_2
    movs	r7, #2
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r6, #0
    bne	.L_skip_3
    movs	r7, #20
.L_skip_3:
    ldr	r0, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r4, r0, r2
    movs	r0, #128
    lsl	r0, r0, #2
    ldrh	r3, [r4, #0]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_4
    bl	PreviousNameEntryPage
    movs	r1, #1
.L_skip_4:
    movs	r0, #128
    lsl	r0, r0, #1
    ldrh	r2, [r4, #0]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_5
    bl	NextNameEntryPage
    movs	r1, #1
.L_skip_5:
    cmp	r1, #0
    beq	.L_skip_6
    add	r0, r5, #0
    add	r1, r6, #0
    bl	MoveNameEntryPanel
    b	.L_skip_7
    .ltorg
.L_skip_6:
    movs	r0, #64
    ldrh	r4, [r4, #0]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_8
    ldr	r1, =ScreenWork
    ldrh	r2, [r1, #20]
    movs	r0, #240
    lsl	r0, r0, #2
    and	r0, r2
    add	r3, r1, #0
    cmp	r0, #0
    bne	.L_skip_9
    ldrb	r1, [r3, #20]
    lsl	r0, r1, #26
    lsr	r0, r0, #26
    lsr	r1, r7, #1
    cmp	r0, r1
    bcs	.L_skip_10
    movs	r0, #13
    neg	r0, r0
    ldrb	r2, [r3, #0]
    and	r0, r2
    movs	r1, #4
    orr	r0, r1
    strb	r0, [r3, #0]
    ldrh	r0, [r3, #0]
    lsl	r1, r0, #21
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    movs	r0, #13
    neg	r0, r0
    ldrb	r1, [r3, #0]
    and	r0, r1
    movs	r1, #8
    orr	r0, r1
    strb	r0, [r3, #0]
    ldrh	r2, [r3, #0]
    lsl	r1, r2, #21
.L_skip_11:
    lsr	r1, r1, #28
    lsl	r1, r1, #3
    movs	r0, #121
    neg	r0, r0
    ldrb	r2, [r3, #1]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #1]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r3, #2]
    and	r0, r1
    movs	r1, #3
    orr	r0, r1
    strb	r0, [r3, #2]
    add	r0, r3, #0
    add	r0, #44
    movs	r1, #3
    movs	r2, #0
    bl	ObjAnimeSetAnim
    b	.L_skip_12
.L_skip_9:
    lsl	r0, r2, #22
    lsr	r0, r0, #28
    sub	r0, #1
    movs	r1, #15
    and	r0, r1
    lsl	r0, r0, #6
    ldr	r1, =~Date_month_MASK
    and	r1, r2
    orr	r1, r0
    strh	r1, [r3, #20]
.L_skip_12:
    movs	r0, #0
    bl	PlaySfx
.L_skip_8:
    ldr	r1, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #128
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_13
    ldr	r1, =ScreenWork
    ldrh	r4, [r1, #20]
    lsl	r2, r4, #22
    lsr	r0, r2, #28
    add	r3, r1, #0
    cmp	r0, #4
    bhi	.L_skip_14
    add	r0, #1
    movs	r1, #15
    and	r0, r1
    lsl	r0, r0, #6
    ldr	r1, =~Date_month_MASK
    and	r1, r4
    orr	r1, r0
    strh	r1, [r3, #20]
    b	.L_skip_15
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_14:
    ldrb	r1, [r3, #20]
    lsl	r0, r1, #26
    lsr	r0, r0, #26
    lsr	r1, r7, #1
    cmp	r0, r1
    bcs	.L_skip_16
    movs	r0, #13
    neg	r0, r0
    ldrb	r2, [r3, #0]
    and	r0, r2
    movs	r1, #4
    orr	r0, r1
    strb	r0, [r3, #0]
    ldrh	r0, [r3, #0]
    lsl	r1, r0, #21
    b	.L_skip_17
.L_skip_16:
    movs	r0, #13
    neg	r0, r0
    ldrb	r1, [r3, #0]
    and	r0, r1
    movs	r1, #8
    orr	r0, r1
    strb	r0, [r3, #0]
    ldrh	r2, [r3, #0]
    lsl	r1, r2, #21
.L_skip_17:
    lsr	r1, r1, #28
    lsl	r1, r1, #3
    movs	r0, #121
    neg	r0, r0
    ldrb	r2, [r3, #1]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #1]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r3, #2]
    and	r0, r1
    movs	r1, #3
    orr	r0, r1
    strb	r0, [r3, #2]
    add	r0, r3, #0
    add	r0, #44
    movs	r1, #3
    movs	r2, #0
    bl	ObjAnimeSetAnim
.L_skip_15:
    movs	r0, #0
    bl	PlaySfx
.L_skip_13:
    ldr	r1, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #32
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_18
    ldr	r3, =ScreenWork
    ldrb	r2, [r3, #20]
    movs	r0, #63
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_19
    movs	r0, #16
    ldrb	r1, [r3, #0]
    orr	r0, r1
    movs	r1, #97
    neg	r1, r1
    and	r0, r1
    strb	r0, [r3, #0]
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r3, #2]
    and	r0, r2
    movs	r1, #4
    orr	r0, r1
    strb	r0, [r3, #2]
    add	r0, r3, #0
    add	r0, #44
    movs	r1, #7
    neg	r1, r1
    ldrb	r3, [r0, #19]
    and	r1, r3
    strb	r1, [r0, #19]
    movs	r1, #22
    movs	r2, #1
    bl	ObjAnimeSetAnim
    b	.L_skip_20
    .ltorg
.L_skip_19:
    lsl	r0, r2, #26
    lsr	r0, r0, #26
    sub	r0, #1
    movs	r1, #63
    and	r0, r1
    movs	r1, #64
    neg	r1, r1
    and	r1, r2
    orr	r1, r0
    strb	r1, [r3, #20]
.L_skip_20:
    movs	r0, #0
    bl	PlaySfx
.L_skip_18:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #16
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_21
    ldr	r3, =ScreenWork
    ldrb	r4, [r3, #20]
    lsl	r2, r4, #26
    lsr	r1, r2, #26
    sub	r0, r7, #1
    cmp	r1, r0
    bge	.L_skip_22
    add	r0, r1, #0
    add	r0, #1
    movs	r1, #63
    and	r0, r1
    movs	r1, #64
    neg	r1, r1
    and	r1, r4
    orr	r1, r0
    strb	r1, [r3, #20]
    b	.L_skip_23
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_22:
    movs	r0, #16
    ldrb	r1, [r3, #0]
    orr	r0, r1
    movs	r1, #97
    neg	r1, r1
    and	r0, r1
    strb	r0, [r3, #0]
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r3, #2]
    and	r0, r2
    movs	r1, #4
    orr	r0, r1
    strb	r0, [r3, #2]
    add	r0, r3, #0
    add	r0, #44
    movs	r1, #7
    neg	r1, r1
    ldrb	r3, [r0, #19]
    and	r1, r3
    strb	r1, [r0, #19]
    movs	r1, #22
    movs	r2, #1
    bl	ObjAnimeSetAnim
.L_skip_23:
    movs	r0, #0
    bl	PlaySfx
.L_skip_21:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #1
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    bl	F_080A85C8
    ldr	r2, =ScreenWork
    ldrb	r0, [r2, #11]
    cmp	r0, #0
    beq	.L_skip_24
    movs	r0, #13
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #8
    orr	r0, r1
    strb	r0, [r2, #0]
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #21
    lsr	r1, r1, #28
    lsl	r1, r1, #3
    movs	r0, #121
    neg	r0, r0
    ldrb	r3, [r2, #1]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #1]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #2]
    and	r0, r1
    movs	r1, #3
    orr	r0, r1
    strb	r0, [r2, #2]
    add	r0, r2, #0
    add	r0, #44
    movs	r1, #3
    movs	r2, #0
    bl	ObjAnimeSetAnim
.L_skip_24:
    movs	r0, #1
    bl	PlaySfx
.L_skip_7:
    movs	r0, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
