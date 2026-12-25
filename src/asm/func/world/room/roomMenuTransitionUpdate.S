.file "roomMenuTransitionUpdate.S"
.thumb
RoomMenuTransitionUpdate:
    push	{r4, r5, r6, r7, lr}
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r7, #0
    ldr	r4, =RoomState
    ldr	r2, =RoomState_return_step
    add	r6, r4, r2
    ldrb	r3, [r6, #0]
    lsl	r5, r3, #29
    lsr	r2, r5, #29
    cmp	r2, #1
    beq	.L_skip
    cmp	r2, #1
    bgt	.L_skip_2
    cmp	r2, #0
    beq	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r2, #2
    beq	.L_skip_5
    cmp	r2, #3
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    b	.L_skip_4
.L_skip_3:
    bl	SetUpRoomBackgrounds
    movs	r0, #170
    lsl	r0, r0, #1
    add	r2, r4, r0
    movs	r0, #17
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #33
    neg	r1, r1
    and	r0, r1
    strb	r0, [r2, #0]
    bl	F_0809BF84
    movs	r1, #57
    neg	r1, r1
    ldrb	r2, [r6, #0]
    and	r1, r2
    lsl	r0, r1, #29
    lsr	r0, r0, #29
    add	r0, #1
    movs	r2, #7
    and	r0, r2
    movs	r2, #8
    neg	r2, r2
    and	r1, r2
    orr	r1, r0
    strb	r1, [r6, #0]
    b	.L_skip_8
.L_skip:
    ldr	r5, [r4, #12]
    cmp	r0, #0
    beq	.L_skip_9
    bl	GetEventScript
    b	.L_skip_10
.L_skip_9:
    ldrb	r1, [r5, #1]
    lsr	r0, r1, #4
    lsl	r0, r0, #1
    add	r0, r5, r0
.L_skip_10:
    str	r0, [r4, #12]
.L_loop:
    bl	RoomScriptExecutor
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_loop
    ldr	r4, =RoomState
    str	r5, [r4, #12]
    bl	ReloadRoomBackground
    bl	RoomUiUpdate
    ldr	r2, =RoomState_return_step
    add	r3, r4, r2
    ldrb	r2, [r3, #0]
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    lsl	r4, r3, #26
    lsr	r2, r4, #29
    ldr	r0, =RoomNpcs
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #2
    add	r1, r1, r0
    movs	r0, #228
    lsl	r0, r0, #1
    add	r1, r1, r0
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #29
    cmp	r0, #0
    bge	.L_skip_12
    add	r4, r2, #0
    ldr	r1, =MessageText
    add	r0, r4, #0
    bl	ReloadLayer
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_13
    add	r0, r4, #0
    bl	ShowLayer
    ldrb	r2, [r6, #0]
    lsl	r1, r2, #26
    lsr	r1, r1, #29
    add	r1, #1
    movs	r0, #7
    and	r1, r0
    lsl	r1, r1, #3
    movs	r0, #57
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r6, #0]
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    lsr	r0, r4, #29
    add	r0, #1
    movs	r1, #7
    and	r0, r1
    lsl	r0, r0, #3
    movs	r1, #57
    neg	r1, r1
    and	r1, r3
    orr	r1, r0
    strb	r1, [r6, #0]
.L_skip_13:
    ldr	r0, =RoomState
    ldr	r1, =RoomState_return_step
    add	r3, r0, r1
    ldrb	r1, [r3, #0]
    movs	r0, #56
    and	r0, r1
    cmp	r0, #16
    bne	.L_skip_8
    movs	r2, #57
    neg	r2, r2
    and	r2, r1
.L_skip_11:
    lsl	r1, r2, #29
    lsr	r1, r1, #29
    add	r1, #1
    movs	r0, #7
    and	r1, r0
    movs	r0, #8
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #0]
    b	.L_skip_8
    .ltorg
.L_skip_7:
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r2, #232
    lsl	r2, r2, #5
    add	r0, r2, #0
    strh	r0, [r1, #0]
    lsr	r1, r5, #29
    add	r1, #1
    movs	r0, #7
    and	r1, r0
    movs	r0, #8
    neg	r0, r0
    and	r0, r3
    orr	r0, r1
    strb	r0, [r6, #0]
    b	.L_skip_8
.L_skip_4:
    cmp	r1, #1
    bne	.L_skip_14
    ldr	r0, =RoomState
    movs	r1, #162
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    bl	PlayMusic
.L_skip_14:
    ldr	r0, =RoomState
    ldr	r2, =RoomState_return_step
    add	r1, r0, r2
    movs	r0, #8
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    movs	r7, #1
.L_skip_8:
    add	r0, r7, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
