.file "_F_080089FC.S"
.thumb
F_080089FC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r4, r0, #0
    ldr	r0, =DuelFieldState
    ldr	r1, [r0, #0]
    movs	r2, #255
    lsl	r2, r2, #9
    and	r1, r2
    add	r5, r0, #0
    cmp	r1, #0
    bne	.L_skip
    ldr	r2, =DuelState
    ldr	r3, =0xFFFFFE1F
    add	r1, r3, #0
    ldrh	r0, [r2, #24]
    and	r1, r0
    strh	r1, [r2, #24]
    movs	r0, #1
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_2
    mov	r8, r2
    mov	ip, r3
    add	r3, r1, #0
    movs	r7, #15
    movs	r6, #1
.L_loop:
    lsl	r0, r3, #23
    lsr	r0, r0, #28
    add	r0, #1
    and	r0, r7
    lsl	r0, r0, #5
    mov	r2, ip
    and	r2, r3
    orr	r2, r0
    add	r3, r2, #0
    lsl	r1, r2, #23
    lsr	r1, r1, #28
    add	r0, r6, #0
    lsl	r0, r1
    and	r0, r4
    cmp	r0, #0
    beq	.L_loop
    mov	r1, r8
    strh	r2, [r1, #24]
.L_skip_2:
    ldr	r0, =0x0000FEFF
    ldrh	r1, [r5, #4]
    and	r0, r1
    strh	r0, [r5, #4]
    add	r0, r4, #0
    bl	F_08092034
    ldr	r2, [r5, #0]
    lsl	r1, r2, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =~DuelFieldState_unk_0_9_MASK
    and	r0, r2
    orr	r0, r1
    str	r0, [r5, #0]
.L_skip:
    bl	F_080925D8
    cmp	r0, #0
    bne	.L_skip_3
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, [pc, #20]
    ldr	r1, [r0, #0]
    ldr	r2, =0xFFFE01FF
    and	r1, r2
    str	r1, [r0, #0]
    movs	r0, #1
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    strh	r0, [r4, #10]
    lsl	r2, r0, #8
    .ltorg
