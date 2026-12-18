.file "_F_080E10F4.S"
.thumb
F_080E10F4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    mov	r8, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    lsl	r2, r2, #16
    lsr	r4, r2, #16
    movs	r0, #128
    ldr	r2, =TextState
    ldrb	r2, [r2, #15]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #15
    and	r4, r0
    lsl	r0, r4, #4
    orr	r4, r0
    lsl	r0, r4, #16
    lsr	r4, r0, #16
    lsl	r0, r4, #8
    orr	r4, r0
    lsl	r0, r4, #16
    lsr	r4, r0, #16
    movs	r7, #0
    movs	r2, #0
    ldr	r3, =TextState
    ldr	r0, [r3, #8]
    lsl	r0, r0, #14
    lsr	r0, r0, #24
    cmp	r2, r0
    bge	.L_skip
    ldrh	r5, [r3, #8]
    lsl	r5, r5, #22
    str	r5, [sp, #0]
    lsl	r1, r1, #5
    str	r1, [sp, #4]
.L_loop_3:
    mov	r3, r8
    movs	r1, #0
    ldr	r6, [sp, #0]
    lsr	r0, r6, #24
    add	r2, #1
    mov	r9, r2
    cmp	r1, r0
    bge	.L_skip_2
    ldr	r0, =TextState
    ldr	r0, [r0, #0]
    mov	ip, r0
    ldr	r2, =0x00000FFF
    mov	sl, r2
.L_loop_2:
    lsl	r0, r7, #6
    mov	r5, ip
    add	r2, r5, r0
    add	r7, #1
    add	r1, #1
    str	r1, [sp, #8]
    movs	r5, #15
.L_loop:
    cmp	r4, #0
    beq	.L_skip_3
    strh	r4, [r3, #0]
.L_skip_3:
    ldrb	r0, [r2, #0]
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r0, =0x0000FFF0
    ldrh	r6, [r3, #0]
    and	r0, r6
    strh	r0, [r3, #0]
    ldrb	r1, [r2, #0]
    orr	r0, r1
    strh	r0, [r3, #0]
.L_skip_4:
    ldrb	r0, [r2, #1]
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r1, =0x0000FF0F
    ldrh	r6, [r3, #0]
    and	r1, r6
    strh	r1, [r3, #0]
    ldrb	r6, [r2, #1]
    lsl	r0, r6, #4
    orr	r1, r0
    strh	r1, [r3, #0]
.L_skip_5:
    ldrb	r0, [r2, #2]
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r1, =0x0000F0FF
    ldrh	r0, [r3, #0]
    and	r1, r0
    strh	r1, [r3, #0]
    ldrb	r6, [r2, #2]
    lsl	r0, r6, #8
    orr	r1, r0
    strh	r1, [r3, #0]
.L_skip_6:
    ldrb	r0, [r2, #3]
    cmp	r0, #0
    beq	.L_skip_7
    mov	r1, sl
    ldrh	r0, [r3, #0]
    and	r1, r0
    strh	r1, [r3, #0]
    ldrb	r6, [r2, #3]
    lsl	r0, r6, #12
    orr	r1, r0
    strh	r1, [r3, #0]
.L_skip_7:
    add	r2, #4
    add	r3, #2
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop
    ldr	r1, [sp, #8]
    ldr	r2, =TextState
    ldrh	r2, [r2, #8]
    lsl	r0, r2, #22
    lsr	r0, r0, #24
    cmp	r1, r0
    blt	.L_loop_2
.L_skip_2:
    ldr	r3, [sp, #4]
    add	r8, r3
    mov	r2, r9
    ldr	r5, =TextState
    ldr	r0, [r5, #8]
    lsl	r0, r0, #14
    lsr	r0, r0, #24
    cmp	r2, r0
    blt	.L_loop_3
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
