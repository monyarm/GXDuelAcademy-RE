.file "_F_080C45E0.S"
.thumb
F_080C45E0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    str	r0, [sp, #0]
    ldr	r0, [sp, #40]
    ldr	r4, [sp, #44]
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	sl, r2
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    mov	r9, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    ldrh	r1, [r4, #0]
    lsl	r0, r1, #1
    add	r1, r0, #0
    add	r1, #8
    add	r1, r4, r1
    add	r0, #16
    add	r4, r4, r0
    ldrh	r1, [r1, #0]
    lsl	r0, r1, #5
    add	r4, r4, r0
    mov	ip, r4
    mov	r6, ip
    add	r6, #8
    movs	r2, #0
    str	r2, [sp, #4]
    mov	r3, ip
    ldrh	r3, [r3, #0]
    cmp	r2, r3
    bcs	.L_skip
.L_loop:
    ldrh	r0, [r6, #0]
    add	r6, #2
    ldrh	r5, [r6, #0]
    add	r6, #2
    movs	r4, #63
    and	r4, r0
    movs	r7, #255
    lsl	r7, r7, #8
    and	r0, r7
    ldr	r3, [sp, #0]
    lsr	r1, r0, #3
    add	r0, r4, #0
    orr	r0, r1
    add	r2, r5, #0
    movs	r7, #192
    lsl	r7, r7, #4
    and	r2, r7
    cmp	r4, #31
    bls	.L_skip_2
    movs	r0, #128
    lsl	r0, r0, #4
    add	r3, r3, r0
    add	r0, r4, #0
    sub	r0, #32
    orr	r1, r0
    lsl	r0, r1, #16
    lsr	r0, r0, #16
.L_skip_2:
    mov	r4, sl
    add	r1, r0, r4
    lsl	r1, r1, #16
    ldr	r7, =0x000003FF
    and	r5, r7
    lsr	r1, r1, #15
    add	r1, r1, r3
    mov	r3, r8
    add	r0, r5, r3
    orr	r2, r0
    mov	r4, r9
    lsl	r0, r4, #12
    orr	r2, r0
    strh	r2, [r1, #0]
    ldr	r0, [sp, #4]
    add	r0, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #4]
    mov	r7, ip
    ldrh	r7, [r7, #0]
    cmp	r0, r7
    bcc	.L_loop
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
