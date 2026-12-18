.file "_F_080C9DA4.S"
.thumb
F_080C9DA4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    mov	sl, r2
    ldr	r2, [sp, #40]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r9, r0
    lsl	r1, r1, #16
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    str	r2, [sp, #0]
    lsl	r0, r1, #8
    lsr	r6, r0, #24
    lsr	r1, r1, #24
    mov	ip, r1
    movs	r4, #0
    cmp	r4, ip
    bge	.L_skip
.L_loop_2:
    movs	r2, #0
    add	r0, r4, #1
    str	r0, [sp, #4]
    cmp	r2, r6
    bge	.L_skip_2
    movs	r7, #128
    lsl	r7, r7, #5
    mov	r8, r7
    ldr	r0, [sp, #0]
    lsl	r5, r0, #12
.L_loop:
    mov	r7, r9
    add	r1, r4, r7
    mov	r0, sl
    cmp	r1, #31
    ble	.L_skip_3
    add	r0, r8
    sub	r1, #32
.L_skip_3:
    lsl	r1, r1, #5
    orr	r1, r2
    lsl	r1, r1, #16
    lsr	r1, r1, #15
    add	r1, r1, r0
    add	r0, r5, #0
    ldrh	r7, [r3, #0]
    orr	r0, r7
    strh	r0, [r1, #0]
    add	r3, #2
    add	r2, #1
    cmp	r2, r6
    blt	.L_loop
.L_skip_2:
    ldr	r4, [sp, #4]
    cmp	r4, ip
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
    .hword 0x0000   @ pad to 4-byte boundary
