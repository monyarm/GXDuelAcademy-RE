.file "_F_08008ACC.S"
.thumb
F_08008ACC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r0, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r6, [r0, #0]
    bl	F_08092210
    movs	r0, #64
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip
    ldr	r5, =DuelState
    ldr	r2, =0xFFFFFE1F
    mov	r8, r2
    movs	r0, #15
    mov	ip, r0
    movs	r7, #1
.L_loop:
    ldr	r2, [r5, #24]
    lsl	r2, r2, #7
    lsr	r2, r2, #16
    ldrh	r4, [r5, #24]
    lsl	r1, r4, #23
    lsr	r1, r1, #28
    add	r1, #1
    mov	r0, ip
    and	r1, r0
    lsl	r3, r1, #5
    mov	r0, r8
    and	r0, r4
    orr	r0, r3
    strh	r0, [r5, #24]
    asr	r2, r1
    and	r2, r7
    cmp	r2, #0
    beq	.L_loop
.L_skip:
    movs	r0, #128
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r5, =DuelState
    ldr	r1, =0xFFFFFE1F
    mov	r8, r1
    movs	r2, #15
    mov	ip, r2
    movs	r7, #1
.L_loop_2:
    ldr	r2, [r5, #24]
    lsl	r2, r2, #7
    lsr	r2, r2, #16
    ldrh	r4, [r5, #24]
    lsl	r1, r4, #23
    lsr	r1, r1, #28
    sub	r1, #1
    mov	r0, ip
    and	r1, r0
    lsl	r3, r1, #5
    mov	r0, r8
    and	r0, r4
    orr	r0, r3
    strh	r0, [r5, #24]
    asr	r2, r1
    and	r2, r7
    cmp	r2, #0
    beq	.L_loop_2
.L_skip_2:
    movs	r0, #2
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r1, =DuelState
    ldr	r0, =0xFFFFFE1F
    ldrh	r2, [r1, #24]
    and	r0, r2
    strh	r0, [r1, #24]
    ldr	r1, =UnkRam_020281F8
    movs	r0, #1
    strb	r0, [r1, #0]
    sub	r0, #2
    b	.L_return
    .ltorg
.L_skip_3:
    movs	r0, #1
    and	r6, r0
    cmp	r6, #0
    bne	.L_skip_4
    movs	r0, #0
    b	.L_return
.L_skip_4:
    movs	r0, #1
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
