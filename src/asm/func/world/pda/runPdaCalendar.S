.file "runPdaCalendar.S"
.thumb
RunPdaCalendar:
    push	{r4, r5, r6, r7, lr}
    ldr	r4, =ScreenWork
    add	r7, r4, #0
    add	r7, #40
    movs	r0, #1
    ldrb	r1, [r7, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r1, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #64
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    ldrh	r0, [r4, #44]
    cmp	r0, #0
    beq	.L_skip_2
    bl	MoveListRowUp
.L_skip_2:
    ldr	r1, =SysState
    movs	r3, #164
    lsl	r3, r3, #1
    add	r1, r1, r3
    movs	r0, #128
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r1, =ScreenWork
    ldrh	r0, [r1, #44]
    add	r0, #16
    ldrh	r1, [r1, #42]
    cmp	r0, r1
    bge	.L_skip_3
    bl	MoveListRowDown
.L_skip_3:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #3
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    bl	F_080BE980
    ldr	r1, =ScreenWork
    add	r1, #40
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #2
    bl	PlaySfx
.L_skip_4:
    bl	DrawPdaCalendar
    b	.L_skip_5
    .ltorg
.L_skip:
    ldr	r0, =SysState
    movs	r3, #165
    lsl	r3, r3, #1
    add	r1, r0, r3
    movs	r0, #128
    lsl	r0, r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r0, [r4, #24]
    movs	r1, #5
    bl	CanMoveInCalendar
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_6
    ldrh	r2, [r4, #32]
    lsl	r0, r2, #22
    lsr	r0, r0, #28
    sub	r0, #1
    movs	r1, #15
    and	r0, r1
    lsl	r0, r0, #6
    ldr	r3, =0xFFFFFC3F
    add	r1, r3, #0
    and	r1, r2
    orr	r1, r0
    strh	r1, [r4, #32]
    movs	r0, #240
    lsl	r0, r0, #2
    and	r0, r1
    add	r6, r4, #0
    add	r6, #32
    cmp	r0, #0
    bne	.L_skip_7
    and	r1, r3
    movs	r2, #192
    lsl	r2, r2, #2
    add	r0, r2, #0
    orr	r1, r0
    strh	r1, [r4, #32]
    ldrb	r2, [r6, #0]
    lsl	r1, r2, #26
    lsr	r1, r1, #26
    sub	r1, #1
    movs	r0, #63
    and	r1, r0
    movs	r0, #64
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r6, #0]
.L_skip_7:
    ldrb	r3, [r6, #0]
    lsl	r0, r3, #26
    lsr	r0, r0, #26
    ldrh	r2, [r4, #32]
    lsl	r1, r2, #22
    lsr	r1, r1, #28
    add	r5, r4, #0
    add	r5, #33
    ldrb	r3, [r5, #0]
    lsr	r2, r3, #2
    bl	DateToDays
    str	r0, [r4, #24]
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #26
    lsr	r0, r0, #26
    ldrh	r2, [r4, #32]
    lsl	r1, r2, #22
    lsr	r1, r1, #28
    bl	GetNumberOfDaysInMonth
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    ldrb	r2, [r5, #0]
    lsr	r0, r2, #2
    cmp	r1, r0
    bcs	.L_skip_8
    lsl	r1, r1, #2
    movs	r0, #3
    and	r0, r2
    orr	r0, r1
    strb	r0, [r5, #0]
.L_skip_8:
    bl	UpdateCalendarGrid
    movs	r0, #31
    neg	r0, r0
    ldrb	r3, [r7, #0]
    and	r0, r3
    strb	r0, [r7, #0]
    ldrh	r4, [r4, #32]
    lsl	r0, r4, #22
    lsr	r0, r0, #28
    bl	DrawMonthName
    movs	r0, #0
    bl	PlaySfx
.L_skip_6:
    ldr	r0, =SysState
    movs	r2, #165
    lsl	r2, r2, #1
    add	r1, r0, r2
    movs	r0, #128
    lsl	r0, r0, #1
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_9
    ldr	r4, =ScreenWork
    ldr	r0, [r4, #24]
    movs	r1, #4
    bl	CanMoveInCalendar
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_9
    ldrh	r2, [r4, #32]
    lsl	r0, r2, #22
    lsr	r0, r0, #28
    add	r0, #1
    movs	r1, #15
    and	r0, r1
    lsl	r0, r0, #6
    ldr	r3, =0xFFFFFC3F
    add	r1, r3, #0
    and	r1, r2
    orr	r1, r0
    strh	r1, [r4, #32]
    lsl	r0, r1, #22
    lsr	r0, r0, #28
    add	r6, r4, #0
    add	r6, #32
    cmp	r0, #12
    bls	.L_skip_10
    and	r1, r3
    movs	r0, #64
    orr	r1, r0
    strh	r1, [r4, #32]
    ldrb	r2, [r6, #0]
    lsl	r1, r2, #26
    lsr	r1, r1, #26
    add	r1, #1
    movs	r0, #63
    and	r1, r0
    movs	r0, #64
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r6, #0]
.L_skip_10:
    ldrb	r3, [r6, #0]
    lsl	r0, r3, #26
    lsr	r0, r0, #26
    ldrh	r2, [r4, #32]
    lsl	r1, r2, #22
    lsr	r1, r1, #28
    add	r5, r4, #0
    add	r5, #33
    ldrb	r3, [r5, #0]
    lsr	r2, r3, #2
    bl	DateToDays
    str	r0, [r4, #24]
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #26
    lsr	r0, r0, #26
    ldrh	r2, [r4, #32]
    lsl	r1, r2, #22
    lsr	r1, r1, #28
    bl	GetNumberOfDaysInMonth
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    ldrb	r2, [r5, #0]
    lsr	r0, r2, #2
    cmp	r1, r0
    bcs	.L_skip_11
    lsl	r1, r1, #2
    movs	r0, #3
    and	r0, r2
    orr	r0, r1
    strb	r0, [r5, #0]
.L_skip_11:
    bl	UpdateCalendarGrid
    add	r0, r4, #0
    add	r0, #40
    movs	r1, #31
    neg	r1, r1
    ldrb	r3, [r0, #0]
    and	r1, r3
    strb	r1, [r0, #0]
    ldrh	r4, [r4, #32]
    lsl	r0, r4, #22
    lsr	r0, r0, #28
    bl	DrawMonthName
    movs	r0, #0
    bl	PlaySfx
.L_skip_9:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #64
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_12
    ldr	r5, =ScreenWork
    ldr	r0, [r5, #24]
    movs	r1, #0
    bl	CanMoveInCalendar
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_13
    ldrh	r1, [r5, #32]
    lsl	r4, r1, #22
    lsr	r4, r4, #28
    ldr	r0, [r5, #24]
    sub	r0, #7
    str	r0, [r5, #24]
    add	r1, r5, #0
    add	r1, #32
    bl	DaysToDate
    ldrh	r2, [r5, #32]
    lsl	r1, r2, #22
    lsr	r0, r1, #28
    cmp	r0, r4
    beq	.L_skip_14
    bl	DrawMonthName
.L_skip_14:
    bl	UpdateCalendarGrid
    add	r1, r5, #0
    add	r1, #40
    movs	r0, #31
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    movs	r0, #0
    bl	PlaySfx
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    movs	r0, #3
    bl	PlaySfx
.L_skip_12:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #128
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_15
    ldr	r5, =ScreenWork
    ldr	r0, [r5, #24]
    movs	r1, #1
    bl	CanMoveInCalendar
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_16
    ldrh	r1, [r5, #32]
    lsl	r4, r1, #22
    lsr	r4, r4, #28
    ldr	r0, [r5, #24]
    add	r0, #7
    str	r0, [r5, #24]
    add	r1, r5, #0
    add	r1, #32
    bl	DaysToDate
    ldrh	r2, [r5, #32]
    lsl	r1, r2, #22
    lsr	r0, r1, #28
    cmp	r0, r4
    beq	.L_skip_17
    bl	DrawMonthName
.L_skip_17:
    bl	UpdateCalendarGrid
    add	r1, r5, #0
    add	r1, #40
    movs	r0, #31
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    movs	r0, #0
    bl	PlaySfx
    b	.L_skip_15
    .ltorg
.L_skip_16:
    movs	r0, #3
    bl	PlaySfx
.L_skip_15:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #32
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_18
    ldr	r5, =ScreenWork
    ldr	r0, [r5, #24]
    movs	r1, #2
    bl	CanMoveInCalendar
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_19
    ldrh	r1, [r5, #32]
    lsl	r4, r1, #22
    lsr	r4, r4, #28
    ldr	r0, [r5, #24]
    sub	r0, #1
    str	r0, [r5, #24]
    add	r1, r5, #0
    add	r1, #32
    bl	DaysToDate
    ldrh	r2, [r5, #32]
    lsl	r1, r2, #22
    lsr	r0, r1, #28
    cmp	r0, r4
    beq	.L_skip_20
    bl	DrawMonthName
.L_skip_20:
    bl	UpdateCalendarGrid
    add	r1, r5, #0
    add	r1, #40
    movs	r0, #31
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    movs	r0, #0
    bl	PlaySfx
    b	.L_skip_18
    .ltorg
.L_skip_19:
    movs	r0, #3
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
    ldr	r5, =ScreenWork
    ldr	r0, [r5, #24]
    movs	r1, #3
    bl	CanMoveInCalendar
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_22
    ldrh	r1, [r5, #32]
    lsl	r4, r1, #22
    lsr	r4, r4, #28
    ldr	r0, [r5, #24]
    add	r0, #1
    str	r0, [r5, #24]
    add	r1, r5, #0
    add	r1, #32
    bl	DaysToDate
    ldrh	r2, [r5, #32]
    lsl	r1, r2, #22
    lsr	r0, r1, #28
    cmp	r0, r4
    beq	.L_skip_23
    bl	DrawMonthName
.L_skip_23:
    bl	UpdateCalendarGrid
    add	r1, r5, #0
    add	r1, #40
    movs	r0, #31
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    movs	r0, #0
    bl	PlaySfx
    b	.L_skip_21
    .ltorg
.L_skip_22:
    movs	r0, #3
    bl	PlaySfx
.L_skip_21:
    ldr	r1, =ScreenWork
    add	r4, r1, #0
    add	r4, #40
    ldrb	r2, [r4, #0]
    lsl	r0, r2, #27
    lsr	r0, r0, #28
    cmp	r0, #4
    bhi	.L_skip_24
    ldr	r0, [r1, #24]
    bl	F_080BEC70
.L_skip_24:
    bl	DrawPdaCalendar
    ldr	r0, =SysState
    movs	r3, #164
    lsl	r3, r3, #1
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_25
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    movs	r0, #2
    bl	PlaySfx
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_25:
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #28
    cmp	r0, #4
    bls	.L_skip_5
    bl	F_080BE9C0
    movs	r0, #1
    ldrb	r2, [r4, #0]
    orr	r0, r2
    strb	r0, [r4, #0]
    movs	r0, #1
    bl	PlaySfx
.L_skip_5:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
