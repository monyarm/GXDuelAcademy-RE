.file "_F_080DF5F0.S"
.thumb
F_080DF5F0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    mov	sl, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #0]
    movs	r0, #7
    add	r4, r1, #0
    and	r4, r0
    mov	r9, r2
    mov	r3, r9
    and	r3, r0
    mov	r9, r3
    asr	r5, r1, #3
    asr	r2, r2, #3
    str	r2, [sp, #4]
    movs	r6, #128
    lsl	r6, r6, #8
    mov	ip, r6
    ldr	r2, =TextState
    add	r1, r2, #0
    add	r1, #44
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #15
    mov	r8, r0
    mov	r1, r8
    mov	r2, sl
    and	r1, r2
    mov	r8, r1
    movs	r3, #1
    mov	sl, r3
    movs	r7, #15
.L_loop:
    ldr	r0, [sp, #0]
    mov	r6, ip
    and	r0, r6
    add	r6, r4, #1
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r1, =TextState
    ldrh	r1, [r1, #8]
    lsl	r0, r1, #22
    lsr	r0, r0, #24
    ldr	r2, [sp, #4]
    mul	r0, r2
    add	r0, r5, r0
    lsl	r0, r0, #6
    ldr	r1, =TextState
    ldr	r3, [r1, #0]
    add	r3, r3, r0
    lsr	r0, r4, #31
    add	r0, r4, r0
    asr	r0, r0, #1
    mov	r2, r9
    lsl	r1, r2, #2
    add	r0, r0, r1
    add	r3, r3, r0
    mov	r0, sl
    and	r4, r0
    lsl	r0, r4, #2
    mov	r2, r8
    lsl	r2, r0
    add	r1, r6, #0
    mov	r0, sl
    and	r1, r0
    lsl	r1, r1, #2
    movs	r0, #15
    lsl	r0, r1
    ldrb	r1, [r3, #0]
    and	r0, r1
    orr	r2, r0
    strb	r2, [r3, #0]
.L_skip_2:
    add	r4, r6, #0
    mov	r2, ip
    lsr	r2, r2, #1
    mov	ip, r2
    cmp	r4, #7
    ble	.L_skip_3
    movs	r4, #0
    add	r5, #1
.L_skip_3:
    sub	r7, #1
    cmp	r7, #0
    bge	.L_loop
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    add	r3, r2, #0
    movs	r7, #15
.L_loop_2:
    ldr	r0, [sp, #0]
    mov	r6, ip
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r2, [r3, #0]
    mov	r0, r9
    lsl	r1, r0, #3
    add	r1, r4, r1
    ldrh	r6, [r3, #8]
    lsl	r0, r6, #22
    lsr	r0, r0, #24
    ldr	r6, [sp, #4]
    mul	r0, r6
    add	r0, r5, r0
    lsl	r0, r0, #6
    add	r1, r1, r0
    add	r2, r2, r1
    mov	r0, sl
    strb	r0, [r2, #0]
.L_skip_5:
    add	r4, #1
    mov	r1, ip
    lsr	r1, r1, #1
    mov	ip, r1
    cmp	r4, #7
    ble	.L_skip_6
    movs	r4, #0
    add	r5, #1
.L_skip_6:
    sub	r7, #1
    cmp	r7, #0
    bge	.L_loop_2
.L_skip_4:
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
