.file "_F_0809ACA8.S"
.thumb
F_0809ACA8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    movs	r0, #0
    mov	r8, r0
    mov	sl, r0
    movs	r6, #4
    ldr	r0, =DuelSettings
    ldrb	r4, [r0, #0]
    add	r3, r0, #0
    cmp	r4, #1
    bls	.L_skip
    ldrb	r2, [r3, #1]
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r0, r1, #30
    add	r0, #1
    add	r5, r2, #0
    mul	r5, r0
    mov	r8, r5
    lsr	r1, r1, #30
    add	r1, #1
    add	r0, r2, #0
    mul	r0, r1
    lsl	r0, r0, #2
    mov	sl, r0
.L_skip:
    cmp	r4, #4
    bne	.L_skip_2
    ldr	r0, [r3, #0]
    lsl	r0, r0, #13
    cmp	r0, #0
    blt	.L_skip_2
    movs	r6, #6
.L_skip_2:
    ldrb	r0, [r3, #0]
    cmp	r0, #1
    bne	.L_skip_3
    ldrb	r3, [r3, #1]
    lsr	r1, r3, #2
    movs	r0, #1
    and	r1, r0
    neg	r0, r1
    orr	r0, r1
    asr	r4, r0, #31
    movs	r0, #4
    and	r4, r0
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    add	r4, r6, #0
.L_skip_4:
    ldr	r5, =DuelFieldState + 0x38
    movs	r1, #15
    mov	r9, r1
    movs	r7, #16
    neg	r7, r7
    add	r0, r7, #0
    ldrb	r2, [r5, #18]
    and	r0, r2
    orr	r6, r0
    strb	r6, [r5, #18]
    mov	r0, r8
    bl	F_0809A98C
    ldr	r6, =DuelSettings
    movs	r0, #1
    mov	r8, r0
    ldrb	r1, [r6, #2]
    and	r0, r1
    movs	r1, #0
    cmp	r0, #0
    bne	.L_skip_5
    add	r1, r4, #0
.L_skip_5:
    mov	r2, r9
    and	r1, r2
    add	r0, r7, #0
    ldrb	r2, [r5, #18]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r5, #18]
    movs	r2, #164
    lsl	r2, r2, #2
    mov	r0, sl
    movs	r1, #48
    bl	F_0809AAB4
    mov	r0, r8
    ldrb	r1, [r6, #2]
    and	r0, r1
    movs	r1, #0
    cmp	r0, #0
    beq	.L_skip_6
    add	r1, r4, #0
.L_skip_6:
    mov	r2, r9
    and	r1, r2
    add	r0, r7, #0
    ldrb	r2, [r5, #18]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r5, #18]
    movs	r2, #180
    lsl	r2, r2, #2
    mov	r0, sl
    movs	r1, #112
    bl	F_0809AB18
    ldrb	r0, [r6, #0]
    cmp	r0, #0
    bne	.L_return
    add	r2, r5, #0
    add	r2, #20
    add	r0, r7, #0
    ldrb	r5, [r2, #18]
    and	r0, r5
    strb	r0, [r2, #18]
    mov	r0, r8
    ldrb	r6, [r6, #2]
    and	r0, r6
    ldr	r1, =0x00700030
    cmp	r0, #0
    bne	.L_skip_7
    ldr	r1, =0x00300030
.L_skip_7:
    add	r0, r2, #0
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
