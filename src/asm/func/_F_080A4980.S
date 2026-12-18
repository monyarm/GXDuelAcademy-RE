.file "_F_080A4980.S"
.thumb
F_080A4980:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #0]
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r6, [r0, #0]
    ldr	r2, =OBJ_PLTT + 0x20
    mov	sl, r2
    ldr	r0, =0x00000544
    add	r0, r0, r6
    mov	r9, r0
    movs	r0, #4
    mov	r1, r9
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r2, =0x000004D2
    add	r2, r2, r6
    mov	r8, r2
    ldrh	r4, [r2, #0]
    movs	r0, #154
    lsl	r0, r0, #3
    add	r7, r6, r0
    ldrh	r0, [r7, #0]
    sub	r0, #1
    strh	r0, [r7, #0]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    sub	r4, r4, r0
    ldr	r1, =0x000004CC
    add	r0, r6, r1
    movs	r2, #0
    ldrsh	r0, [r0, r2]
    sub	r1, #4
    add	r5, r6, r1
    movs	r2, #0
    ldrsh	r1, [r5, r2]
    sub	r0, r0, r1
    mul	r0, r4
    mov	r2, r8
    ldrh	r1, [r2, #0]
    bl	BiosDiv
    ldrh	r5, [r5, #0]
    add	r0, r5, r0
    ldr	r2, =0x000004C4
    add	r1, r6, r2
    strh	r0, [r1, #0]
    ldr	r1, =0x000004CE
    add	r0, r6, r1
    movs	r2, #0
    ldrsh	r0, [r0, r2]
    sub	r1, #4
    add	r5, r6, r1
    movs	r2, #0
    ldrsh	r1, [r5, r2]
    sub	r0, r0, r1
    mul	r0, r4
    mov	r2, r8
    ldrh	r1, [r2, #0]
    bl	BiosDiv
    ldrh	r5, [r5, #0]
    add	r0, r5, r0
    ldr	r2, =0x000004C6
    add	r1, r6, r2
    strh	r0, [r1, #0]
    ldrh	r4, [r7, #0]
    cmp	r4, #0
    bne	.L_skip
    ldr	r0, [sp, #0]
    cmp	r0, #1
    bne	.L_skip_2
    ldrh	r0, [r6, #34]
    bl	F_080A47AC
.L_skip_2:
    mov	r1, r8
    strh	r4, [r1, #0]
    strh	r4, [r7, #0]
    movs	r0, #5
    neg	r0, r0
    mov	r2, r9
    ldrb	r2, [r2, #0]
    and	r0, r2
    movs	r1, #8
    orr	r0, r1
    mov	r1, r9
    strb	r0, [r1, #0]
.L_skip:
    ldr	r2, =0x000004D4
    add	r0, r6, r2
    ldr	r1, =0x000004C4
    add	r3, r6, r1
    sub	r2, #14
    add	r1, r6, r2
    ldrh	r1, [r1, #0]
    lsl	r2, r1, #16
    ldrh	r3, [r3, #0]
    orr	r2, r3
    movs	r1, #4
    bl	F_080A8310
    mov	r0, sl
    ldrh	r3, [r0, #16]
    movs	r2, #8
    mov	r1, sl
    add	r1, #16
.L_loop:
    ldrh	r0, [r1, #2]
    strh	r0, [r1, #0]
    add	r1, #2
    add	r2, #1
    cmp	r2, #14
    bls	.L_loop
    mov	r1, sl
    strh	r3, [r1, #30]
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
