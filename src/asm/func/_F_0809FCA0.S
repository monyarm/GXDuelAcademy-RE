.file "_F_0809FCA0.S"
.thumb
.thumb_func
.type F_0809FCA0, %function
F_0809FCA0:
    push	{r4, r5, lr}
    ldr	r1, =D_097EDA38
    ldr	r0, =SysState
    movs	r2, #249
    lsl	r2, r2, #1
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #18
    lsr	r2, r0, #24
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    cmp	r2, #0
    beq	.L_skip_2
    cmp	r2, #6
    beq	.L_skip_2
    bl	F_0809E094
.L_skip_2:
    ldr	r1, =D_097EDA38
    ldr	r4, =SysState
    movs	r0, #249
    lsl	r0, r0, #1
    add	r5, r4, r0
    ldrh	r2, [r5, #0]
    lsl	r0, r2, #18
    lsr	r0, r0, #24
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    bl	CallFunctionBxR0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_3
    ldrh	r2, [r5, #0]
    lsl	r1, r2, #18
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #6
    ldr	r3, =0xFFFFC03F
    add	r0, r3, #0
    and	r0, r2
    orr	r0, r1
    strh	r0, [r5, #0]
    ldr	r0, =0x000001F3
    add	r1, r4, r0
    movs	r0, #63
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #250
    lsl	r0, r0, #1
    add	r2, r4, r0
    movs	r0, #64
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    strb	r0, [r2, #0]
    ldrh	r0, [r2, #0]
    and	r3, r0
    strh	r3, [r2, #0]
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFC03FFF
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r1, =RoomState
    movs	r2, #170
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_skip_3:
    ldrh	r5, [r5, #0]
    lsl	r0, r5, #18
    lsr	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip_4
    cmp	r0, #6
    beq	.L_skip_4
    bl	F_0809E0A4
.L_skip_4:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #1
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
