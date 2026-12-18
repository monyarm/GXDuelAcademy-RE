.file "_F_08090A28.S"
.thumb
F_08090A28:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	r8, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    str	r2, [sp, #4]
    ldrh	r1, [r3, #0]
    lsl	r0, r1, #1
    add	r1, r0, #0
    add	r1, #8
    add	r1, r1, r3
    mov	r9, r1
    add	r0, #16
    add	r3, r3, r0
    str	r3, [sp, #8]
    lsl	r0, r2, #5
    ldr	r2, =VRAM + 0x4000
    add	r4, r0, r2
    ldrh	r1, [r1, #0]
    lsl	r0, r1, #5
    add	r0, r0, r3
    mov	sl, r0
    mov	r6, sl
    add	r6, #8
    movs	r5, #0
    cmp	r1, #0
    beq	.L_skip
    mov	r3, r8
    lsl	r3, r3, #8
    mov	ip, r3
.L_loop:
    ldr	r7, [sp, #8]
    ldrh	r1, [r7, #0]
    lsl	r1, r1, #16
    lsr	r0, r1, #16
    movs	r2, #15
    add	r3, r0, #0
    and	r3, r2
    movs	r2, #240
    and	r0, r2
    lsl	r0, r0, #4
    orr	r3, r0
    lsr	r1, r1, #24
    movs	r2, #15
    and	r2, r1
    lsr	r1, r1, #4
    lsl	r1, r1, #8
    orr	r2, r1
    add	r0, r3, #0
    movs	r1, #255
    lsl	r1, r1, #8
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    mov	r7, ip
    add	r0, r3, r7
    lsl	r0, r0, #16
    lsr	r3, r0, #16
.L_skip_2:
    movs	r1, #255
    add	r0, r3, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    mov	r7, r8
    add	r0, r3, r7
    lsl	r0, r0, #16
    lsr	r3, r0, #16
.L_skip_3:
    strh	r3, [r4, #0]
    add	r4, #2
    add	r0, r2, #0
    movs	r3, #255
    lsl	r3, r3, #8
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_4
    mov	r7, ip
    add	r0, r2, r7
    lsl	r0, r0, #16
    lsr	r2, r0, #16
.L_skip_4:
    add	r0, r2, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    mov	r1, r8
    add	r0, r2, r1
    lsl	r0, r0, #16
    lsr	r2, r0, #16
.L_skip_5:
    strh	r2, [r4, #0]
    add	r4, #2
    ldr	r2, [sp, #8]
    add	r2, #2
    str	r2, [sp, #8]
    add	r0, r5, #1
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    mov	r3, r9
    ldrh	r3, [r3, #0]
    lsl	r0, r3, #4
    cmp	r5, r0
    blt	.L_loop
.L_skip:
    movs	r5, #0
    mov	r7, sl
    ldrh	r7, [r7, #0]
    cmp	r5, r7
    bcs	.L_skip_6
    movs	r0, #255
    lsl	r0, r0, #8
    mov	r8, r0
    movs	r4, #192
    lsl	r4, r4, #19
    ldr	r3, =0x00000FFF
.L_loop_2:
    ldrh	r1, [r6, #0]
    add	r6, #2
    ldrh	r2, [r6, #0]
    add	r6, #2
    movs	r0, #63
    and	r0, r1
    mov	r7, r8
    and	r1, r7
    lsr	r1, r1, #3
    orr	r0, r1
    ldr	r1, [sp, #0]
    add	r0, r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #15
    add	r0, r0, r4
    and	r2, r3
    ldr	r7, [sp, #4]
    lsr	r1, r7, #1
    add	r2, r2, r1
    strh	r2, [r0, #0]
    add	r0, r5, #1
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    mov	r0, sl
    ldrh	r0, [r0, #0]
    cmp	r5, r0
    bcc	.L_loop_2
.L_skip_6:
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
