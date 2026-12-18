.file "_F_0809C92C.S"
.thumb
F_0809C92C:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #8
    ldr	r0, =SysState
    ldr	r1, =0x000001F3
    add	r7, r0, r1
    ldrb	r2, [r7, #0]
    lsr	r1, r2, #6
    movs	r2, #250
    lsl	r2, r2, #1
    add	r6, r0, r2
    movs	r5, #63
    add	r0, r5, #0
    ldrb	r2, [r6, #0]
    and	r0, r2
    lsl	r0, r0, #2
    orr	r0, r1
    str	r0, [sp, #0]
    ldr	r4, =RoomState
    movs	r1, #18
    ldrsh	r0, [r4, r1]
    str	r0, [sp, #4]
    add	r0, r4, #0
    add	r0, #36
    movs	r2, #20
    ldrsh	r1, [r4, r2]
    add	r3, sp, #4
    mov	r2, sp
    bl	F_080CBC28
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r3, [sp, #0]
    movs	r2, #3
    and	r2, r3
    lsl	r2, r2, #6
    mov	ip, r2
    add	r1, r5, #0
    ldrb	r2, [r7, #0]
    and	r1, r2
    mov	r2, ip
    orr	r1, r2
    strb	r1, [r7, #0]
    lsr	r3, r3, #2
    and	r3, r5
    movs	r1, #64
    neg	r1, r1
    ldrb	r2, [r6, #0]
    and	r1, r2
    orr	r1, r3
    strb	r1, [r6, #0]
    ldr	r1, [sp, #4]
    strh	r1, [r4, #18]
    add	sp, #8
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
