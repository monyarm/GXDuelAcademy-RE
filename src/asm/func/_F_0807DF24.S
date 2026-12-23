.file "_F_0807DF24.S"
.thumb
F_0807DF24:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    movs	r5, #0
    ldr	r0, =DuelFieldState
    add	r1, r0, #0
    add	r1, #98
    ldrb	r2, [r1, #0]
    cmp	r5, r2
    bge	.L_return
    add	r6, r0, #0
    ldr	r7, =SysState + SysState_frame_count
    mov	r8, r7
    mov	r9, r1
.L_loop:
    lsl	r0, r5, #1
    add	r1, r6, #0
    add	r1, #100
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    movs	r1, #128
    add	r4, r0, #0
    and	r4, r1
    lsl	r4, r4, #24
    lsr	r4, r4, #31
    bl	PlaceToCursor
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetPlacePoint
    lsl	r3, r0, #16
    lsr	r3, r3, #16
    lsr	r0, r0, #16
    mov	r2, r8
    ldrh	r2, [r2, #0]
    lsr	r1, r2, #2
    movs	r2, #3
    and	r1, r2
    sub	r1, #12
    add	r0, r0, r1
    lsl	r0, r0, #16
    orr	r3, r0
    lsl	r4, r4, #6
    movs	r7, #132
    lsl	r7, r7, #1
    add	r2, r7, #0
    sub	r2, r2, r4
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    add	r0, r3, #0
    movs	r1, #64
    bl	AddOamEntry
    add	r5, #1
    mov	r0, r9
    ldrb	r0, [r0, #0]
    cmp	r5, r0
    blt	.L_loop
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
