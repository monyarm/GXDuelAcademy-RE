.file "_F_0807C37C.S"
.thumb
F_0807C37C:
    push	{r4, r5, r6, r7, lr}
    movs	r4, #0
    ldr	r0, =DuelFieldState
    add	r1, r0, #0
    add	r1, #98
    ldrb	r2, [r1, #0]
    cmp	r4, r2
    bge	.L_return
    add	r5, r0, #0
    ldr	r7, =SysState + SysState_frame_count
    add	r6, r1, #0
.L_loop:
    lsl	r0, r4, #1
    add	r1, r5, #0
    add	r1, #100
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    bl	PlaceToCursor
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetFieldCursorPosition
    lsl	r3, r0, #16
    lsr	r3, r3, #16
    lsr	r0, r0, #16
    ldrh	r1, [r7, #0]
    lsr	r2, r1, #2
    movs	r1, #3
    and	r2, r1
    sub	r3, #4
    sub	r2, #12
    add	r0, r0, r2
    lsl	r0, r0, #16
    orr	r3, r0
    add	r0, r3, #0
    movs	r1, #64
    movs	r2, #200
    bl	AddOamEntry
    add	r4, #1
    ldrb	r2, [r6, #0]
    cmp	r4, r2
    blt	.L_loop
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
