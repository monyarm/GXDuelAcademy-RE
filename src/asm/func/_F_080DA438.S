.file "_F_080DA438.S"
.thumb
F_080DA438:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    add	r4, r3, #0
    ldr	r3, [sp, #44]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	sl, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	r9, r2
    lsl	r6, r3, #16
    lsr	r3, r6, #16
    ldrh	r1, [r4, #0]
    lsl	r0, r1, #1
    add	r1, r0, #0
    add	r1, #8
    add	r1, r4, r1
    str	r1, [sp, #4]
    add	r0, #16
    add	r0, r4, r0
    ldrh	r2, [r1, #0]
    lsl	r1, r2, #5
    add	r0, r0, r1
    mov	r8, r0
    mov	r5, r8
    add	r5, #8
    mov	r0, sl
    mov	r1, r9
    add	r2, r4, #0
    bl	F_080DA3E4
    movs	r7, #0
    mov	r3, r8
    ldrh	r3, [r3, #0]
    cmp	r7, r3
    bcs	.L_skip
    lsr	r0, r6, #24
    lsl	r0, r0, #11
    mov	ip, r0
.L_loop:
    ldrh	r1, [r5, #0]
    add	r5, #2
    ldrh	r3, [r5, #0]
    add	r5, #2
    movs	r4, #63
    and	r4, r1
    movs	r6, #255
    lsl	r6, r6, #8
    and	r1, r6
    movs	r0, #192
    lsl	r0, r0, #19
    add	r0, ip
    str	r0, [sp, #8]
    lsr	r1, r1, #3
    add	r0, r4, #0
    orr	r0, r1
    add	r2, r3, #0
    movs	r6, #192
    lsl	r6, r6, #4
    and	r2, r6
    cmp	r4, #31
    bls	.L_skip_2
    ldr	r0, =VRAM + 0x800
    add	r0, ip
    str	r0, [sp, #8]
    add	r0, r4, #0
    sub	r0, #32
    orr	r1, r0
    lsl	r0, r1, #16
    lsr	r0, r0, #16
.L_skip_2:
    ldr	r4, [sp, #0]
    add	r1, r0, r4
    lsl	r1, r1, #16
    ldr	r6, =0x000003FF
    and	r3, r6
    lsr	r1, r1, #15
    ldr	r0, [sp, #8]
    add	r1, r1, r0
    mov	r4, r9
    add	r0, r3, r4
    orr	r2, r0
    mov	r6, sl
    lsr	r0, r6, #4
    lsl	r0, r0, #12
    orr	r2, r0
    strh	r2, [r1, #0]
    add	r0, r7, #1
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    mov	r0, r8
    ldrh	r0, [r0, #0]
    cmp	r7, r0
    bcc	.L_loop
.L_skip:
    ldr	r1, [sp, #4]
    ldrh	r0, [r1, #0]
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
