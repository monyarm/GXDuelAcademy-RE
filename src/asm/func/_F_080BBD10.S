.file "_F_080BBD10.S"
.thumb
F_080BBD10:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    add	r2, r0, #0
    ldr	r0, =SysState
    movs	r1, #228
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r3, [r0, #0]
    cmp	r3, #0
    beq	.L_skip
    str	r2, [sp, #4]
    str	r3, [sp, #8]
    bl	F_080BB890
    ldr	r3, [sp, #8]
    ldrh	r4, [r3, #16]
    lsr	r1, r4, #8
    lsl	r1, r1, #6
    add	r0, r0, r1
    add	r5, r0, #0
    add	r5, #66
    ldrb	r7, [r3, #18]
    sub	r7, #2
    ldrh	r6, [r3, #18]
    lsr	r0, r6, #8
    sub	r0, #2
    mov	r9, r0
    ldrh	r1, [r3, #8]
    lsr	r0, r1, #8
    lsl	r0, r0, #28
    lsr	r0, r0, #16
    str	r0, [sp, #0]
    ldr	r1, [r3, #0]
    movs	r0, #6
    and	r1, r0
    neg	r0, r1
    orr	r0, r1
    lsr	r0, r0, #31
    mov	sl, r0
    ldr	r2, [sp, #4]
    cmp	r2, #0
    beq	.L_skip
    cmp	r2, r9
    bhi	.L_skip
    movs	r4, #0
    mov	r0, r9
    sub	r6, r0, r2
    cmp	r4, r6
    bcs	.L_skip_2
    lsl	r2, r2, #6
    mov	r8, r2
.L_loop:
    mov	r0, r8
    add	r1, r5, r0
    add	r0, r5, #0
    lsl	r2, r7, #1
    str	r3, [sp, #8]
    bl	F_080E1CBC
    add	r5, #64
    add	r4, #1
    ldr	r3, [sp, #8]
    cmp	r4, r6
    bcc	.L_loop
.L_skip_2:
    add	r1, r6, #0
    cmp	r1, r9
    bcs	.L_skip
    movs	r0, #32
    sub	r0, r0, r7
    lsl	r2, r0, #1
.L_loop_3:
    movs	r4, #0
    add	r1, #1
    cmp	r4, r7
    bcs	.L_skip_3
.L_loop_2:
    ldrh	r0, [r3, #12]
    add	r0, sl
    ldr	r6, [sp, #0]
    orr	r0, r6
    strh	r0, [r5, #0]
    add	r5, #2
    add	r4, #1
    cmp	r4, r7
    bcc	.L_loop_2
.L_skip_3:
    add	r5, r5, r2
    cmp	r1, r9
    bcc	.L_loop_3
.L_skip:
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
