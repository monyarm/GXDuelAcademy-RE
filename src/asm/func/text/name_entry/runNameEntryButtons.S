.file "runNameEntryButtons.S"
.thumb
RunNameEntryButtons:
    push	{r4, r5, r6, r7, lr}
    ldr	r4, =ScreenWork
    ldrh	r0, [r4, #0]
    lsl	r2, r0, #21
    lsr	r1, r2, #28
    movs	r3, #1
    add	r0, r3, #0
    lsl	r0, r1
    movs	r5, #9
    neg	r5, r5
    add	r1, r5, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    movs	r0, #0
    lsr	r2, r2, #28
    cmp	r2, #5
    bls	.L_skip
    movs	r0, #1
.L_skip:
    add	r6, r0, #0
    ldr	r0, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r5, r0, r1
    ldrh	r1, [r5, #0]
    movs	r0, #128
    lsl	r0, r0, #2
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    bl	PreviousNameEntryPage
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #128
    lsl	r0, r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    bl	NextNameEntryPage
    b	.L_skip_3
.L_skip_4:
    movs	r0, #48
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    ldrb	r2, [r4, #0]
    lsl	r1, r2, #28
    lsr	r1, r1, #30
    add	r0, r3, #0
    and	r0, r1
    add	r0, #1
    lsl	r0, r0, #2
    movs	r1, #13
    neg	r1, r1
    and	r1, r2
    orr	r1, r0
    strb	r1, [r4, #0]
    movs	r0, #0
    bl	PlaySfx
.L_skip_5:
    movs	r0, #64
    ldrh	r5, [r5, #0]
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r0, =~Date_month_MASK
    ldrh	r2, [r4, #20]
    and	r0, r2
    movs	r3, #160
    lsl	r3, r3, #1
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r4, #20]
    movs	r0, #13
    neg	r0, r0
    ldrb	r5, [r4, #0]
    and	r0, r5
    strb	r0, [r4, #0]
    cmp	r6, #0
    beq	.L_skip_7
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r4, #2]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r4, #2]
    add	r0, r4, #0
    add	r0, #44
    movs	r1, #2
    b	.L_skip_8
    .ltorg
.L_skip_7:
    cmp	r7, #0
    beq	.L_skip_9
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r4, #2]
    and	r0, r2
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r4, #2]
    add	r0, r4, #0
    add	r0, #44
    movs	r1, #1
.L_skip_8:
    movs	r2, #0
    bl	ObjAnimeSetAnim
    b	.L_skip_10
.L_skip_9:
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r4, #2]
    and	r0, r3
    strb	r0, [r4, #2]
    add	r0, r4, #0
    add	r0, #44
    movs	r1, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
.L_skip_10:
    movs	r2, #0
    ldr	r0, =ScreenWork
    ldrb	r0, [r0, #1]
    lsl	r1, r0, #25
    lsr	r0, r1, #28
    cmp	r0, #5
    bls	.L_skip_11
    movs	r2, #1
.L_skip_11:
    lsr	r0, r1, #28
    movs	r1, #1
    lsl	r1, r0
    movs	r5, #9
    neg	r5, r5
    add	r0, r5, #0
    and	r1, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r0, r2, #0
    bl	MoveNameEntryPanel
    movs	r0, #0
    bl	PlaySfx
.L_skip_6:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #128
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_12
    ldr	r2, =ScreenWork
    ldr	r0, =~Date_month_MASK
    ldrh	r1, [r2, #20]
    and	r0, r1
    strh	r0, [r2, #20]
    movs	r0, #13
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    strb	r0, [r2, #0]
    cmp	r6, #0
    beq	.L_skip_13
    movs	r0, #16
    neg	r0, r0
    ldrb	r5, [r2, #2]
    and	r0, r5
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #2]
    add	r0, r2, #0
    add	r0, #44
    movs	r1, #2
    b	.L_skip_14
    .ltorg
.L_skip_13:
    cmp	r7, #0
    beq	.L_skip_15
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #2]
    and	r0, r1
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r2, #2]
    add	r0, r2, #0
    add	r0, #44
    movs	r1, #1
.L_skip_14:
    movs	r2, #0
    bl	ObjAnimeSetAnim
    b	.L_skip_16
.L_skip_15:
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r2, #2]
    and	r0, r3
    strb	r0, [r2, #2]
    add	r0, r2, #0
    add	r0, #44
    movs	r1, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
.L_skip_16:
    movs	r2, #0
    ldr	r0, =ScreenWork
    ldrb	r0, [r0, #1]
    lsl	r1, r0, #25
    lsr	r0, r1, #28
    cmp	r0, #5
    bls	.L_skip_17
    movs	r2, #1
.L_skip_17:
    lsr	r0, r1, #28
    movs	r1, #1
    lsl	r1, r0
    movs	r5, #9
    neg	r5, r5
    add	r0, r5, #0
    and	r1, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r0, r2, #0
    bl	MoveNameEntryPanel
    movs	r0, #0
    bl	PlaySfx
.L_skip_12:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r3, #1
    add	r0, r3, #0
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r2, =ScreenWork
    ldrb	r1, [r2, #0]
    lsl	r0, r1, #28
    lsr	r0, r0, #30
    cmp	r0, #1
    beq	.L_skip_18
    cmp	r0, #2
    beq	.L_skip_19
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_18:
    bl	DeleteLetter
    b	.L_skip_3
.L_skip_19:
    ldrb	r0, [r2, #4]
    cmp	r0, #0
    bne	.L_skip_20
    add	r0, r3, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_20
.L_loop:
    movs	r0, #3
    bl	PlaySfx
    b	.L_skip_3
.L_skip_20:
    bl	F_080A84E8
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_21
    bl	ShowUnsuitableNameBox
    b	.L_loop
.L_skip_21:
    movs	r0, #1
    bl	PlaySfx
    movs	r0, #1
    b	.L_return
.L_skip_3:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
