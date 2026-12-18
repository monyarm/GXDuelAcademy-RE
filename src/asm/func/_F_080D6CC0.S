.file "_F_080D6CC0.S"
.thumb
F_080D6CC0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r0, #0
    mov	sl, r0
    cmp	r2, r1
    bcc	.L_skip
    movs	r6, #24
    ldr	r0, =ScreenWork
    movs	r1, #242
    lsl	r1, r1, #4
    ldrh	r0, [r0, #16]
    and	r1, r0
    movs	r0, #144
    lsl	r0, r0, #1
    cmp	r1, r0
    bne	.L_skip_2
    movs	r1, #1
    mov	sl, r1
    b	.L_skip_2
    .ltorg
.L_skip:
    lsl	r0, r2, #1
    add	r0, r0, r2
    lsl	r0, r0, #3
    bl	F_080F240C
    lsl	r0, r0, #16
    lsr	r6, r0, #16
.L_skip_2:
    add	r0, r6, #0
    add	r0, #232
    add	r4, r0, #0
    asr	r4, r4, #8
    lsl	r4, r4, #8
    sub	r4, r0, r4
    lsl	r4, r4, #16
    movs	r0, #251
    lsl	r0, r0, #1
    mov	r9, r0
    add	r0, r4, #0
    mov	r1, r9
    orr	r0, r1
    ldr	r5, =0x000040C0
    ldr	r7, =0x00008498
    add	r1, r5, #0
    add	r2, r7, #0
    bl	F_080E2DF4
    movs	r0, #53
    mov	r8, r0
    orr	r4, r0
    movs	r3, #128
    lsl	r3, r3, #5
    add	r0, r4, #0
    add	r1, r5, #0
    add	r2, r7, #0
    bl	F_080E347C
    mov	r1, sl
    cmp	r1, #0
    beq	.L_skip_3
    ldr	r0, =0x009001F6
    movs	r4, #129
    lsl	r4, r4, #7
    movs	r6, #128
    lsl	r6, r6, #6
    add	r1, r4, #0
    add	r2, r7, #0
    add	r3, r6, #0
    bl	F_080E347C
    ldr	r0, =0x00900016
    ldr	r5, =0x0000849C
    add	r1, r4, #0
    add	r2, r5, #0
    add	r3, r6, #0
    bl	F_080E347C
    ldr	r0, =0x00900035
    movs	r6, #192
    lsl	r6, r6, #6
    add	r1, r4, #0
    add	r2, r5, #0
    add	r3, r6, #0
    bl	F_080E347C
    ldr	r0, =0x00900055
    add	r1, r4, #0
    add	r2, r7, #0
    add	r3, r6, #0
    bl	F_080E347C
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r4, #152
    sub	r4, r4, r6
    lsl	r4, r4, #16
    add	r0, r4, #0
    mov	r1, r9
    orr	r0, r1
    movs	r3, #128
    lsl	r3, r3, #6
    add	r1, r5, #0
    add	r2, r7, #0
    bl	F_080E347C
    mov	r0, r8
    orr	r4, r0
    movs	r3, #192
    lsl	r3, r3, #6
    add	r0, r4, #0
    add	r1, r5, #0
    add	r2, r7, #0
    bl	F_080E347C
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
