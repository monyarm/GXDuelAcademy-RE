.file "_F_080DF0C4.S"
.thumb
F_080DF0C4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #24
    add	r4, r2, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	r9, r1
    lsl	r1, r0, #16
    lsr	r1, r1, #16
    str	r1, [sp, #0]
    lsr	r0, r0, #16
    str	r0, [sp, #4]
    cmp	r4, #0
    beq	.L_skip
    cmp	r3, #0
    beq	.L_skip
    movs	r0, #240
    mov	r1, r9
    and	r1, r0
    mov	r9, r1
    lsl	r0, r1, #1
    movs	r2, #160
    lsl	r2, r2, #19
    add	r0, r0, r2
    add	r1, r3, #0
    movs	r2, #32
    bl	F_080E1CBC
    movs	r0, #0
.L_loop_3:
    movs	r6, #0
    add	r3, r0, #1
    str	r3, [sp, #12]
    ldr	r7, [sp, #4]
    add	r1, r7, r0
    add	r0, r1, #0
    movs	r2, #7
    and	r0, r2
    lsl	r0, r0, #3
    str	r0, [sp, #8]
    asr	r1, r1, #3
    mov	sl, r1
.L_loop_2:
    ldrh	r3, [r4, #0]
    str	r3, [sp, #16]
    movs	r5, #0
    add	r4, #2
    mov	ip, r4
    add	r7, r6, #1
    mov	r8, r7
.L_loop:
    lsl	r0, r5, #2
    ldr	r4, [sp, #16]
    asr	r4, r0
    movs	r0, #15
    and	r4, r0
    cmp	r4, #0
    beq	.L_skip_2
    ldr	r0, =TextState
    ldr	r0, [r0, #0]
    str	r0, [sp, #20]
    ldr	r2, [sp, #0]
    add	r1, r2, r5
    lsl	r0, r6, #2
    add	r1, r1, r0
    add	r2, r1, #0
    movs	r3, #7
    and	r2, r3
    ldr	r7, [sp, #8]
    add	r2, r2, r7
    asr	r1, r1, #3
    ldr	r3, =TextState
    ldrh	r3, [r3, #8]
    lsl	r0, r3, #22
    lsr	r0, r0, #24
    mov	r7, sl
    mul	r7, r0
    add	r0, r7, #0
    add	r1, r1, r0
    lsl	r1, r1, #6
    add	r2, r2, r1
    ldr	r0, [sp, #20]
    add	r3, r0, r2
    mov	r1, r9
    orr	r4, r1
    strb	r4, [r3, #0]
.L_skip_2:
    add	r0, r5, #1
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    cmp	r5, #3
    bls	.L_loop
    mov	r4, ip
    mov	r2, r8
    lsl	r0, r2, #16
    lsr	r6, r0, #16
    cmp	r6, #1
    bls	.L_loop_2
    ldr	r3, [sp, #12]
    lsl	r0, r3, #16
    lsr	r0, r0, #16
    cmp	r0, #7
    bls	.L_loop_3
.L_skip:
    add	sp, #24
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
