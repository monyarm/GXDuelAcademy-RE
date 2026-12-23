.file "_F_080B5F50.S"
.thumb
F_080B5F50:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    str	r0, [sp, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    str	r1, [sp, #4]
    mov	sl, r1
    lsl	r2, r2, #16
    lsr	r6, r2, #16
    mov	r9, r6
    add	r0, r6, #0
    bl	F_080B5C7C
    add	r5, r0, #0
    cmp	r5, #0
    beq	.L_skip
    ldr	r3, =CardListScreen
    movs	r1, #1
    mov	r2, r8
    and	r2, r1
    lsl	r2, r2, #13
    ldr	r0, [sp, #4]
    and	r0, r1
    lsl	r0, r0, #12
    orr	r2, r0
    ldr	r4, =0x00000FFF
    add	r0, r6, #0
    and	r0, r4
    orr	r2, r0
    add	r1, r2, #0
    and	r1, r4
    ldr	r7, =CardListScreen_text_box_shown
    add	r4, r3, r7
    lsl	r1, r1, #4
    movs	r0, #15
    ldrh	r7, [r4, #0]
    and	r0, r7
    orr	r0, r1
    strh	r0, [r4, #0]
    ldr	r0, =CardListScreen_unk_18F0_0
    add	r1, r3, r0
    lsr	r2, r2, #12
    movs	r0, #4
    neg	r0, r0
    ldrb	r4, [r1, #0]
    and	r0, r4
    orr	r0, r2
    strb	r0, [r1, #0]
    ldr	r7, =CardListScreen_unk_18F4
    add	r0, r3, r7
    str	r5, [r0, #0]
    ldr	r0, =CardListScreen_unk_18F8_0
    add	r3, r3, r0
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r3, #0]
    and	r0, r1
    strb	r0, [r3, #0]
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #28
    lsr	r0, r0, #28
    cmp	r0, #5
    beq	.L_skip_2
    cmp	r0, #6
    bne	.L_skip_3
    add	r0, r5, #0
    mov	r1, r8
    ldr	r2, [sp, #4]
    add	r3, r6, #0
    bl	F_080B5DF8
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    add	r0, r5, #0
    ldr	r1, [sp, #0]
    mov	r2, sl
    mov	r3, r9
    bl	F_080B5CEC
.L_skip_4:
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_2
    movs	r0, #0
    b	.L_skip_5
.L_skip_2:
    ldr	r1, =CardListScreen
    ldr	r4, =CardListScreen_text_box_shown
    add	r1, r1, r4
    movs	r0, #8
    ldrb	r7, [r1, #0]
    orr	r0, r7
    strb	r0, [r1, #0]
.L_skip:
    movs	r0, #1
.L_skip_5:
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
