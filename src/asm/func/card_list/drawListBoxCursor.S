.file "drawListBoxCursor.S"
.thumb
DrawListBoxCursor:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    mov	r9, r0
    mov	r8, r1
    ldr	r0, =SysState
    movs	r1, #253
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    movs	r1, #5
    bl	__udivsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r1, #3
    bl	__umodsi3
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    lsl	r0, r2, #2
    add	r0, r0, r2
    lsl	r0, r0, #2
    ldr	r1, =list_box_cursor_frames
    add	r6, r0, r1
    ldrb	r7, [r6, #0]
    lsl	r0, r7, #28
    movs	r5, #0
    cmp	r0, #0
    beq	.L_return
    lsl	r0, r2, #1
    add	r0, r0, r2
    movs	r1, #232
    lsl	r1, r1, #2
    add	r1, r1, r0
    mov	sl, r1
    add	r4, r6, #4
.L_loop:
    ldr	r1, [r4, #0]
    lsl	r0, r1, #20
    lsr	r0, r0, #28
    add	r0, r9
    lsl	r1, r1, #16
    lsr	r1, r1, #28
    add	r1, r8
    lsl	r1, r1, #16
    orr	r0, r1
    ldrh	r1, [r4, #2]
    ldrb	r2, [r4, #0]
    add	r2, sl
    movs	r7, #160
    lsl	r7, r7, #5
    add	r3, r7, #0
    orr	r2, r3
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    bl	AddOamEntry
    add	r4, #4
    add	r5, #1
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    cmp	r5, r0
    blt	.L_loop
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
