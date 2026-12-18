.file "_F_080DC76C.S"
.thumb
F_080DC76C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    add	r4, r0, #0
    add	r5, r1, #0
    ldr	r0, [sp, #40]
    lsl	r2, r2, #16
    lsl	r3, r3, #24
    lsr	r3, r3, #24
    str	r3, [sp, #0]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #4]
    lsl	r0, r2, #8
    lsr	r0, r0, #24
    mov	r8, r0
    lsr	r2, r2, #24
    mov	sl, r2
    movs	r0, #0
    cmp	r0, sl
    bge	.L_skip
.L_loop_2:
    add	r7, r4, #0
    add	r7, #64
    add	r0, #1
    mov	ip, r0
    mov	r0, r8
    cmp	r0, #0
    beq	.L_skip_2
    add	r3, r4, #0
    ldr	r0, =0x00000FFF
    mov	r9, r0
    ldr	r0, [sp, #0]
    lsl	r6, r0, #12
    mov	r4, r8
.L_loop:
    ldrh	r2, [r5, #0]
    ldr	r0, =0x000003FF
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r0, [sp, #4]
    add	r1, r0, r2
    mov	r0, r9
    and	r1, r0
    movs	r0, #240
    lsl	r0, r0, #8
    and	r0, r2
    add	r0, r0, r6
    orr	r1, r0
    strh	r1, [r3, #0]
.L_skip_3:
    add	r5, #2
    add	r3, #2
    sub	r4, #1
    cmp	r4, #0
    bne	.L_loop
.L_skip_2:
    add	r4, r7, #0
    mov	r0, ip
    cmp	r0, sl
    blt	.L_loop_2
.L_skip:
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
