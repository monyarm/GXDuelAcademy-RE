.file "runNameEntryPageWheel.S"
.thumb
RunNameEntryPageWheel:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r4, =ScreenWork
    ldrh	r0, [r4, #0]
    lsl	r2, r0, #21
    lsr	r1, r2, #28
    movs	r0, #1
    lsl	r0, r1
    movs	r3, #9
    neg	r3, r3
    add	r1, r3, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    mov	sl, r7
    movs	r0, #0
    lsr	r2, r2, #28
    cmp	r2, #5
    bls	.L_skip
    movs	r0, #1
.L_skip:
    mov	r8, r0
    movs	r6, #0
    mov	r9, r6
    movs	r0, #15
    ldrb	r1, [r4, #2]
    and	r0, r1
    cmp	r0, #5
    bne	.L_skip_2
    add	r5, r4, #0
    add	r5, #44
    add	r0, r5, #0
    bl	ObjAnimeUpdate
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    movs	r0, #97
    neg	r0, r0
    ldrb	r2, [r4, #0]
    and	r0, r2
    strb	r0, [r4, #0]
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r4, #2]
    and	r0, r3
    movs	r1, #4
    orr	r0, r1
    strb	r0, [r4, #2]
    add	r0, r5, #0
    movs	r1, #22
    movs	r2, #0
    bl	ObjAnimeSetAnim
.L_skip_2:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    add	r0, #248
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    bl	PreviousNameEntryPage
    ldr	r2, =ScreenWork
    ldrb	r1, [r2, #0]
    movs	r0, #96
    and	r0, r1
    cmp	r0, #32
    beq	.L_skip_6
    movs	r0, #97
    neg	r0, r0
    and	r0, r1
    movs	r1, #32
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #2]
    and	r0, r1
    movs	r1, #5
    orr	r0, r1
    strb	r0, [r2, #2]
    add	r0, r2, #0
    add	r0, #44
    movs	r1, #4
    movs	r2, #0
    bl	ObjAnimeSetAnim
.L_skip_6:
    movs	r6, #1
.L_skip_5:
    ldr	r1, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #192
    lsl	r0, r0, #1
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    bl	NextNameEntryPage
    ldr	r4, =ScreenWork
    ldrb	r1, [r4, #0]
    movs	r0, #96
    and	r0, r1
    cmp	r0, #64
    beq	.L_skip_8
    movs	r0, #97
    neg	r0, r0
    and	r0, r1
    movs	r1, #64
    orr	r0, r1
    strb	r0, [r4, #0]
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r4, #2]
    and	r0, r3
    movs	r1, #5
    orr	r0, r1
    strb	r0, [r4, #2]
    add	r4, #44
    add	r0, r4, #0
    movs	r1, #5
    movs	r2, #0
    bl	ObjAnimeSetAnim
    add	r0, r4, #0
    bl	ObjAnimeUpdate
.L_skip_8:
    movs	r6, #1
.L_skip_7:
    cmp	r6, #0
    beq	.L_skip_9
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
    lsr	r7, r0, #16
    movs	r0, #0
    lsr	r2, r2, #28
    cmp	r2, #5
    bls	.L_skip_10
    movs	r0, #1
.L_skip_10:
    mov	r8, r0
    cmp	r7, sl
    beq	.L_skip_9
    bl	UpdateNameEntryLetterPlace
.L_skip_9:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #32
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_11
    mov	r1, r8
    cmp	r1, #0
    beq	.L_skip_12
    ldr	r0, =ScreenWork
    movs	r1, #64
    neg	r1, r1
    ldrb	r2, [r0, #20]
    and	r1, r2
    movs	r2, #1
    b	.L_skip_13
    .ltorg
.L_skip_12:
    cmp	r7, #0
    beq	.L_skip_14
    ldr	r0, =ScreenWork
    movs	r1, #64
    neg	r1, r1
    ldrb	r3, [r0, #20]
    and	r1, r3
    movs	r2, #9
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_14:
    ldr	r0, =ScreenWork
    movs	r1, #64
    neg	r1, r1
    ldrb	r2, [r0, #20]
    and	r1, r2
    movs	r2, #19
.L_skip_13:
    orr	r1, r2
    strb	r1, [r0, #20]
    movs	r0, #0
    bl	PlaySfx
    movs	r3, #1
    mov	r9, r3
.L_skip_11:
    ldr	r0, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r4, r0, r1
    movs	r0, #16
    ldrh	r2, [r4, #0]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_15
    ldr	r1, =ScreenWork
    movs	r0, #64
    neg	r0, r0
    ldrb	r3, [r1, #20]
    and	r0, r3
    strb	r0, [r1, #20]
    movs	r0, #1
    mov	r9, r0
    movs	r0, #0
    bl	PlaySfx
.L_skip_15:
    movs	r0, #1
    ldrh	r4, [r4, #0]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_16
    ldr	r0, =ScreenWork
    movs	r1, #64
    neg	r1, r1
    ldrb	r2, [r0, #20]
    and	r1, r2
    strb	r1, [r0, #20]
    ldr	r1, =~Date_month_MASK
    ldrh	r3, [r0, #20]
    and	r1, r3
    strh	r1, [r0, #20]
    movs	r0, #1
    mov	r9, r0
    movs	r0, #0
    bl	PlaySfx
.L_skip_16:
    mov	r1, r9
    cmp	r1, #0
    beq	.L_skip_4
    ldr	r2, =ScreenWork
    movs	r0, #17
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    strb	r0, [r2, #0]
    mov	r0, r8
    cmp	r0, #0
    beq	.L_skip_17
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #2]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #2]
    add	r0, r2, #0
    add	r0, #44
    movs	r1, #2
    b	.L_skip_18
    .ltorg
.L_skip_17:
    cmp	r7, #0
    beq	.L_skip_19
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r2, #2]
    and	r0, r3
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r2, #2]
    add	r0, r2, #0
    add	r0, #44
    movs	r1, #1
.L_skip_18:
    movs	r2, #0
    bl	ObjAnimeSetAnim
    b	.L_skip_20
.L_skip_19:
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #2]
    and	r0, r1
    strb	r0, [r2, #2]
    add	r0, r2, #0
    add	r0, #44
    movs	r1, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
.L_skip_20:
    ldr	r0, =ScreenWork + 0x2C
    movs	r1, #7
    neg	r1, r1
    ldrb	r2, [r0, #19]
    and	r1, r2
    movs	r2, #2
    orr	r1, r2
    strb	r1, [r0, #19]
.L_skip_4:
    movs	r0, #0
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
