.file "keyHandling.S"
.thumb
KeyHandling:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r0, =REG_KEYINPUT
    ldrh	r0, [r0, #0]
    mvn	r0, r0
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    ldr	r2, =SysState
    movs	r0, #163
    lsl	r0, r0, #1
    add	r3, r2, r0
    ldrh	r1, [r3, #0]
    add	r0, r4, #0
    eor	r0, r1
    add	r6, r4, #0
    and	r6, r0
    movs	r5, #164
    lsl	r5, r5, #1
    add	r5, r5, r2
    mov	r9, r5
    strh	r6, [r5, #0]
    and	r0, r1
    movs	r7, #165
    lsl	r7, r7, #1
    add	r1, r2, r7
    strh	r0, [r1, #0]
    strh	r4, [r3, #0]
    movs	r0, #166
    lsl	r0, r0, #1
    add	r5, r2, r0
    add	r3, r2, #0
    ldrh	r1, [r5, #0]
    cmp	r4, r1
    beq	.L_skip
    movs	r2, #169
    lsl	r2, r2, #1
    add	r1, r3, r2
    movs	r0, #32
    neg	r0, r0
    ldrb	r7, [r1, #0]
    and	r0, r7
    strb	r0, [r1, #0]
    strh	r4, [r5, #0]
    movs	r0, #167
    lsl	r0, r0, #1
    add	r1, r3, r0
    movs	r0, #0
    strh	r0, [r1, #0]
    b	.L_skip_2
    .ltorg
.L_skip:
    movs	r1, #169
    lsl	r1, r1, #1
    add	r1, r1, r3
    mov	ip, r1
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #27
    add	r0, #1
    movs	r2, #31
    mov	r8, r2
    mov	r5, r8
    and	r0, r5
    movs	r7, #32
    neg	r7, r7
    mov	sl, r7
    mov	r2, sl
    and	r2, r1
    orr	r2, r0
    mov	r0, ip
    strb	r2, [r0, #0]
    lsl	r5, r2, #27
    ldrh	r1, [r0, #0]
    lsl	r0, r1, #22
    lsr	r1, r5, #27
    lsr	r0, r0, #27
    cmp	r1, r0
    bls	.L_skip_2
    add	r0, r1, #0
    sub	r0, #1
    mov	r5, r8
    and	r0, r5
    and	r2, r7
    orr	r2, r0
    mov	r0, ip
    strb	r2, [r0, #0]
    movs	r2, #168
    lsl	r2, r2, #1
    add	r1, r3, r2
    add	r0, r4, #0
    ldrh	r1, [r1, #0]
    and	r0, r1
    orr	r0, r6
    mov	r5, r9
    strh	r0, [r5, #0]
    movs	r7, #167
    lsl	r7, r7, #1
    add	r0, r3, r7
    strh	r4, [r0, #0]
.L_skip_2:
    movs	r1, #164
    lsl	r1, r1, #1
    add	r0, r3, r1
    ldrh	r2, [r0, #0]
    cmp	r2, #0
    beq	.L_return
    ldr	r5, =SysState_repeat_timer + 0x1
    add	r4, r3, r5
    ldrb	r7, [r4, #0]
    lsr	r0, r7, #2
    lsl	r0, r0, #1
    add	r5, #1
    add	r1, r3, r5
    add	r0, r0, r1
    strh	r2, [r0, #0]
    ldrb	r2, [r4, #0]
    lsr	r1, r2, #2
    add	r1, #1
    lsl	r1, r1, #2
    movs	r3, #3
    add	r0, r3, #0
    and	r0, r2
    orr	r0, r1
    lsl	r2, r0, #24
    lsr	r2, r2, #26
    movs	r1, #15
    and	r1, r2
    lsl	r1, r1, #2
    and	r0, r3
    orr	r0, r1
    strb	r0, [r4, #0]
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
