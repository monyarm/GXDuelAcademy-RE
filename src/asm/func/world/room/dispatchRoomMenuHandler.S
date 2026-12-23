.file "dispatchRoomMenuHandler.S"
.thumb
DispatchRoomMenuHandler:
    push	{r4, r5, lr}
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r4, [r0, #0]
    cmp	r4, #0
    beq	.L_skip
    ldr	r1, =room_menu_steps
    ldr	r2, =0x0000053C
    add	r0, r4, r2
    ldrh	r2, [r0, #0]
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    add	r0, r2, #0
    cmp	r0, #0
    beq	.L_skip_2
    cmp	r0, #16
    beq	.L_skip_2
    bl	F_080A65D8
.L_skip_2:
    ldr	r1, =room_menu_steps
    ldr	r0, =0x0000053C
    add	r5, r4, r0
    ldrh	r2, [r5, #0]
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    bl	CallFunctionBxR0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_3
    ldrh	r0, [r5, #0]
    add	r0, #1
    movs	r1, #0
    strh	r0, [r5, #0]
    ldr	r2, =0x0000053E
    add	r0, r4, r2
    strh	r1, [r0, #0]
    ldr	r0, =0x00000544
    add	r1, r4, r0
    movs	r0, #65
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_skip_3:
    ldr	r0, =0x00000545
    add	r4, r4, r0
    ldrb	r1, [r4, #0]
    movs	r0, #15
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    bl	F_080A5684
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
.L_skip_4:
    ldrh	r0, [r5, #0]
    cmp	r0, #0
    beq	.L_skip_5
    cmp	r0, #16
    beq	.L_skip_5
    bl	F_080A6604
.L_skip_5:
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
