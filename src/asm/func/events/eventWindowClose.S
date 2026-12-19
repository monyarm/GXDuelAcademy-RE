.file "eventWindowClose.S"
.thumb
EventWindowClose:
    push	{r4, r5, lr}
    ldr	r0, =RoomState
    movs	r1, #170
    lsl	r1, r1, #1
    add	r2, r0, r1
    movs	r0, #2
    ldrb	r1, [r2, #0]
    and	r0, r1
    ldr	r5, =UnkRam_030030D0
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #210
    lsl	r0, r0, #1
    add	r1, r5, r0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #10
    strh	r0, [r5, #4]
    movs	r0, #2
    ldrb	r1, [r2, #0]
    orr	r0, r1
    strb	r0, [r2, #0]
.L_skip:
    ldrh	r1, [r5, #4]
    movs	r2, #4
    ldrsh	r0, [r5, r2]
    cmp	r0, #0
    beq	.L_skip_3
    sub	r0, r1, #1
    strh	r0, [r5, #4]
    movs	r0, #4
    ldrsh	r1, [r5, r0]
    lsl	r0, r1, #4
    sub	r0, r0, r1
    lsl	r0, r0, #1
    movs	r1, #10
    bl	Div
    add	r4, r0, #0
    movs	r2, #4
    ldrsh	r1, [r5, r2]
    lsl	r0, r1, #3
    add	r0, r0, r1
    movs	r1, #10
    bl	Div
    add	r5, r0, #0
    ldr	r0, =0x0009001E
    movs	r1, #1
    bl	F_0809C9FC
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    lsl	r5, r5, #16
    orr	r4, r5
    add	r0, r4, #0
    movs	r1, #0
    bl	F_0809C9FC
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #210
    lsl	r0, r0, #1
    add	r1, r5, r0
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_skip_2:
    movs	r0, #1
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
