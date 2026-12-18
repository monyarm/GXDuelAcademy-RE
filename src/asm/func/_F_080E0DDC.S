.file "_F_080E0DDC.S"
.thumb
F_080E0DDC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #16
    mov	sl, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    str	r1, [sp, #0]
    movs	r0, #0
    mov	r9, r0
    movs	r2, #0
    ldr	r1, =TextState
    ldr	r0, [r1, #8]
    lsl	r0, r0, #14
    lsr	r0, r0, #24
    cmp	r2, r0
    bge	.L_skip
    ldrh	r4, [r1, #8]
    lsl	r4, r4, #22
    str	r4, [sp, #4]
.L_loop_3:
    mov	r3, sl
    movs	r1, #0
    ldr	r6, [sp, #4]
    lsr	r0, r6, #24
    add	r2, #1
    str	r2, [sp, #8]
    cmp	r1, r0
    bge	.L_skip_2
    ldr	r0, =TextState
    ldr	r0, [r0, #0]
    mov	r8, r0
    movs	r2, #255
    lsl	r2, r2, #8
    mov	ip, r2
    movs	r7, #255
    ldr	r5, [sp, #0]
    and	r5, r7
    ldr	r4, [sp, #0]
    and	r4, r2
.L_loop_2:
    mov	r6, r9
    lsl	r0, r6, #6
    mov	r6, r8
    add	r2, r6, r0
    movs	r0, #1
    add	r9, r0
    add	r1, #1
    str	r1, [sp, #12]
    movs	r1, #31
.L_loop:
    ldrb	r0, [r2, #0]
    cmp	r0, #0
    beq	.L_skip_3
    mov	r0, ip
    ldrh	r6, [r3, #0]
    and	r0, r6
    orr	r0, r5
    strh	r0, [r3, #0]
.L_skip_3:
    add	r2, #1
    ldrb	r0, [r2, #0]
    cmp	r0, #0
    beq	.L_skip_4
    add	r0, r7, #0
    ldrh	r6, [r3, #0]
    and	r0, r6
    orr	r0, r4
    strh	r0, [r3, #0]
.L_skip_4:
    add	r3, #2
    add	r2, #1
    sub	r1, #1
    cmp	r1, #0
    bge	.L_loop
    ldr	r1, [sp, #12]
    ldr	r2, =TextState
    ldrh	r2, [r2, #8]
    lsl	r0, r2, #22
    lsr	r0, r0, #24
    cmp	r1, r0
    blt	.L_loop_2
.L_skip_2:
    movs	r4, #128
    lsl	r4, r4, #3
    add	sl, r4
    ldr	r2, [sp, #8]
    ldr	r6, =TextState
    ldr	r0, [r6, #8]
    lsl	r0, r0, #14
    lsr	r0, r0, #24
    cmp	r2, r0
    blt	.L_loop_3
.L_skip:
    add	sp, #16
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
