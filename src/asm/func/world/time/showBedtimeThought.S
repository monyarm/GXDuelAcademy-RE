.file "showBedtimeThought.S"
.thumb
ShowBedtimeThought:
    push	{r4, lr}
    ldr	r4, =RoomState
    ldr	r1, =BaseMemoryAddr
    ldrb	r2, [r1, #0]
    lsl	r0, r2, #27
    lsr	r0, r0, #30
    add	r0, #1
    ldrh	r2, [r4, #18]
    sub	r0, r2, r0
    strh	r0, [r4, #18]
    lsl	r0, r0, #16
    cmp	r0, #0
    bgt	.L_skip
    movs	r0, #0
    strh	r0, [r4, #18]
    ldr	r2, =WeekDay - BaseMemoryAddr
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    movs	r1, #7
    bl	__umodsi3
    cmp	r0, #5
    beq	.L_skip_2
    cmp	r0, #6
    beq	.L_skip_3
    movs	r0, #163
    lsl	r0, r0, #1
    add	r1, r4, r0
    movs	r0, #52
    b	.L_skip_4
    .ltorg
.L_skip_2:
    movs	r2, #163
    lsl	r2, r2, #1
    add	r1, r4, r2
    movs	r0, #50
    b	.L_skip_4
.L_skip_3:
    movs	r0, #163
    lsl	r0, r0, #1
    add	r1, r4, r0
    movs	r0, #51
.L_skip_4:
    strh	r0, [r1, #0]
    movs	r0, #1
    b	.L_return
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
