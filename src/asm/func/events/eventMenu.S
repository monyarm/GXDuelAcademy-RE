.file "eventMenu.S"
.thumb
EventMenu:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    sub	sp, #8
    movs	r1, #0
    mov	r9, r1
    ldrh	r1, [r0, #0]
    sub	r1, #1
    lsl	r1, r1, #16
    lsr	r6, r1, #16
    ldrh	r5, [r0, #2]
    add	r0, #4
    mov	r8, r0
    cmp	r6, #1
    bls	.L_skip
    cmp	r6, #63
    bgt	.L_skip_2
.L_skip:
    add	r1, r6, #0
    lsl	r0, r6, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bcs	.L_skip_3
    movs	r1, #1
.L_skip_3:
    add	r0, r1, #0
    b	.L_skip_4
.L_skip_2:
    movs	r0, #64
.L_skip_4:
    add	r6, r0, #0
    ldr	r2, =RoomState
    movs	r3, #170
    lsl	r3, r3, #1
    add	r1, r2, r3
    movs	r3, #2
    add	r0, r3, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    ldr	r4, =EventWork
    cmp	r0, #0
    bne	.L_skip_5
    cmp	r5, #0
    beq	.L_skip_6
    strh	r0, [r4, #40]
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    strh	r3, [r4, #40]
.L_skip_7:
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r2, r0
    movs	r0, #2
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip_5:
    ldrh	r0, [r4, #40]
    cmp	r0, #9
    bls	.L_skip_8
    b	.L_skip_9
.L_skip_8:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
    .word .L_case_8
    .word .L_case_9
    .word .L_case_10
.L_case:
    ldr	r1, =0x00000B01
    ldr	r2, =0x0000081D
    add	r0, r5, #0
    bl	DialogFormatSetup
    movs	r5, #0
    ldr	r0, =RoomNpcs
    movs	r2, #2
    neg	r2, r2
    movs	r3, #228
    lsl	r3, r3, #1
    add	r1, r0, r3
.L_loop:
    add	r0, r2, #0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    add	r1, #20
    add	r5, #1
    cmp	r5, #1
    bls	.L_loop
    ldr	r0, =SysState
    movs	r1, #228
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_10
    movs	r2, #204
    lsl	r2, r2, #1
    add	r1, r0, r2
    movs	r0, #16
    ldrb	r3, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    bl	DialogUpdateAndCheckBusy
    cmp	r0, #0
    beq	.L_skip_9
    b	.L_skip_10
.L_case_3:
    bl	StartRoomShift
    b	.L_skip_10
.L_case_4:
    bl	ShiftRoomForOptions
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_9
    bl	StartOpenMiddleWindow
    b	.L_skip_10
.L_case_5:
    bl	OpenMiddleWindow
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_9
    ldr	r7, =UnkRam_0203F210
    movs	r5, #0
    cmp	r5, r6
    bcs	.L_skip_11
    mov	r4, r8
.L_loop_2:
    ldrh	r0, [r4, #0]
    bl	GameUiStringById
    stmia	r7!, {r0}
    add	r4, #2
    add	r5, #1
    cmp	r5, r6
    bcc	.L_loop_2
.L_skip_11:
    ldr	r4, =EventWork
    ldr	r1, =ScreenWork
    movs	r2, #240
    lsl	r2, r2, #2
    movs	r0, #24
    str	r0, [sp, #0]
    movs	r0, #0
    str	r0, [sp, #4]
    add	r0, r4, #0
    movs	r3, #15
    bl	InitOptionPicker
    ldr	r2, =UnkRam_0203F210
    movs	r0, #120
    str	r0, [sp, #0]
    movs	r0, #140
    str	r0, [sp, #4]
    add	r0, r6, #0
    movs	r1, #0
    movs	r3, #0
    bl	SetPickerOptions
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_6:
    bl	RunOptionPicker
    ldr	r4, =EventWork
    strh	r0, [r4, #36]
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_9
    bl	StartCloseMiddleWindow
.L_skip_12:
    ldrh	r0, [r4, #40]
    add	r0, #1
    strh	r0, [r4, #40]
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_7:
    bl	CloseMiddleWindow
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_9
    bl	ResetWindows
    b	.L_skip_10
.L_case_8:
    bl	StartRoomShift
    b	.L_skip_10
.L_case_9:
    bl	ShiftRoomBack
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_9
    bl	F_080BD478
.L_skip_10:
    ldr	r1, =EventWork
    ldrh	r0, [r1, #40]
    add	r0, #1
    strh	r0, [r1, #40]
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_10:
    ldrh	r0, [r4, #36]
    sub	r0, #1
    strh	r0, [r4, #36]
    movs	r0, #1
    mov	r9, r0
.L_skip_9:
    mov	r0, r9
    add	sp, #8
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
