.file "eventWindowOpen.S"
.thumb
EventWindowOpen:
    push	{r4, r5, r6, lr}
    ldr	r0, =RoomState
    movs	r1, #170
    lsl	r1, r1, #1
    add	r5, r0, r1
    movs	r0, #2
    ldrb	r2, [r5, #0]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    ldr	r1, =UnkRam_030030D0
    movs	r0, #210
    lsl	r0, r0, #1
    add	r4, r1, r0
    movs	r0, #1
    ldrb	r2, [r4, #0]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_2
    movs	r0, #10
    strh	r0, [r1, #4]
    movs	r1, #176
    lsl	r1, r1, #4
    ldr	r2, =0x0000091E
    movs	r0, #0
    bl	DialogFormatSetup
    movs	r0, #0
    bl	DialogSetTextAlignment
    movs	r0, #1
    ldrb	r1, [r4, #0]
    orr	r0, r1
    strb	r0, [r4, #0]
    movs	r0, #2
    ldrb	r2, [r5, #0]
    orr	r0, r2
    strb	r0, [r5, #0]
.L_skip:
    ldr	r6, =UnkRam_030030D0
    ldrh	r1, [r6, #4]
    movs	r2, #4
    ldrsh	r0, [r6, r2]
    cmp	r0, #0
    beq	.L_skip_2
    sub	r0, r1, #1
    strh	r0, [r6, #4]
    movs	r0, #4
    ldrsh	r1, [r6, r0]
    movs	r5, #10
    sub	r1, r5, r1
    lsl	r0, r1, #4
    sub	r0, r0, r1
    lsl	r0, r0, #1
    movs	r1, #10
    bl	Div
    add	r4, r0, #0
    movs	r1, #4
    ldrsh	r0, [r6, r1]
    sub	r5, r5, r0
    lsl	r0, r5, #3
    add	r0, r0, r5
    movs	r1, #10
    bl	Div
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    lsl	r0, r0, #16
    orr	r4, r0
    add	r0, r4, #0
    movs	r1, #0
    bl	F_0809C9FC
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
