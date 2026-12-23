.file "_F_080CCD7C.S"
.thumb
F_080CCD7C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #8
    ldr	r0, =SysState
    mov	r8, r0
    ldr	r7, =0x000001F3
    add	r7, r8
    ldrb	r2, [r7, #0]
    lsr	r1, r2, #6
    movs	r5, #63
    add	r0, r5, #0
    ldr	r3, =SysState + SysState_step_3
    ldrb	r3, [r3, #0]
    and	r0, r3
    lsl	r0, r0, #2
    orr	r0, r1
    str	r0, [sp, #0]
    ldr	r4, =NextScreen
    movs	r1, #6
    ldrsh	r0, [r4, r1]
    str	r0, [sp, #4]
    add	r0, r4, #0
    add	r0, #8
    ldrh	r1, [r4, #4]
    add	r3, sp, #4
    mov	r2, sp
    bl	F_080CBC28
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    ldr	r2, [sp, #0]
    movs	r1, #3
    and	r1, r2
    lsl	r1, r1, #6
    add	r0, r5, #0
    ldrb	r3, [r7, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r7, #0]
    lsr	r2, r2, #2
    and	r2, r5
    movs	r0, #64
    neg	r0, r0
    ldr	r1, =SysState + SysState_step_3
    ldrb	r1, [r1, #0]
    and	r0, r1
    orr	r0, r2
    ldr	r2, =SysState + SysState_step_3
    strb	r0, [r2, #0]
    ldr	r0, [sp, #4]
    strh	r0, [r4, #6]
    bl	F_080A7E04
    cmp	r6, #1
    bne	.L_skip
    bl	F_080A80C0
    ldr	r0, =SysState_unk_21E
    add	r0, r8
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    ldr	r1, =SysState_unk_222_0
    add	r1, r8
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    movs	r2, #249
    lsl	r2, r2, #1
    add	r2, r8
    ldr	r0, =0xFFFFC03F
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r1, #128
    orr	r0, r1
    strh	r0, [r2, #0]
.L_skip:
    add	r0, r6, #0
    add	sp, #8
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
