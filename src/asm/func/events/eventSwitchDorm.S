.file "eventSwitchDorm.S"
.thumb
EventSwitchDorm:
    push	{lr}
    add	r1, r0, #0
    movs	r2, #0
    ldr	r0, =BaseMemoryAddr
    ldr	r3, =0x00004CE8
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #30
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r0, #2
    beq	.L_skip_5
    b	.L_skip_4
.L_skip_3:
    ldrh	r2, [r1, #0]
    b	.L_skip_4
.L_skip:
    ldrh	r2, [r1, #2]
    b	.L_skip_4
.L_skip_5:
    ldrh	r2, [r1, #4]
.L_skip_4:
    cmp	r2, #0
    beq	.L_skip_6
    add	r0, r2, #0
    bl	GetEventScript
    ldr	r1, =RoomState
    str	r0, [r1, #12]
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #4
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip_6:
    movs	r0, #1
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
