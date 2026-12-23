.file "_F_080DFDC8.S"
.thumb
F_080DFDC8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    add	r7, r3, #0
    ldr	r4, =font_desc_height
    ldr	r3, =TextState
    ldrb	r5, [r3, #8]
    lsl	r2, r5, #30
    lsr	r2, r2, #31
    lsl	r2, r2, #2
    add	r2, r2, r4
    ldr	r2, [r2, #0]
    str	r2, [sp, #0]
    mov	r9, r0
    mov	sl, r1
    mov	r6, r9
    str	r6, [sp, #4]
    movs	r0, #63
    ldrh	r1, [r3, #12]
    and	r0, r1
    strh	r0, [r3, #12]
    ldr	r0, =~TextState_bottom_MASK
    ldrh	r2, [r3, #14]
    and	r0, r2
    strh	r0, [r3, #14]
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop:
    ldrb	r0, [r7, #0]
    lsl	r6, r0, #8
    ldrb	r5, [r7, #1]
    orr	r6, r5
    ldrb	r1, [r7, #2]
    lsl	r5, r1, #8
    ldrb	r2, [r7, #3]
    orr	r5, r2
    cmp	r0, #10
    beq	.L_skip_2
    cmp	r0, #10
    bgt	.L_skip_3
    cmp	r0, #9
    beq	.L_skip_4
    b	.L_skip_5
.L_skip_3:
    cmp	r0, #13
    bne	.L_skip_5
.L_skip_2:
    ldr	r6, [sp, #4]
    mov	r9, r6
    ldrb	r1, [r3, #15]
    lsl	r0, r1, #25
    lsr	r0, r0, #27
    ldr	r2, [sp, #0]
    add	r0, r2, r0
    add	sl, r0
.L_skip_4:
    add	r7, #1
    ldrb	r0, [r7, #0]
    lsl	r6, r0, #8
    ldrb	r1, [r7, #1]
    orr	r6, r1
.L_skip_5:
    movs	r0, #1
    ldrb	r2, [r3, #16]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_6
    movs	r0, #0
    mov	r8, r0
    add	r0, r6, #0
    str	r3, [sp, #8]
    bl	GetSjisGlyphWidth
    add	r4, r0, #0
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    add	r0, r5, #0
    bl	GetSjisGlyphWidth
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    mov	r0, r9
    add	r1, r0, r4
    ldr	r3, [sp, #8]
    ldrh	r3, [r3, #10]
    lsl	r3, r3, #20
    lsr	r0, r3, #22
    cmp	r1, r0
    ble	.L_skip_7
    movs	r0, #1
    mov	r8, r0
.L_skip_7:
    add	r1, r1, r2
    lsr	r0, r3, #22
    cmp	r1, r0
    ble	.L_skip_8
    add	r0, r5, #0
    bl	IsLineStartForbidden
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_8
    movs	r1, #1
    mov	r8, r1
.L_skip_8:
    ldr	r3, =TextState
    mov	r2, r8
    cmp	r2, #0
    beq	.L_skip_6
    ldr	r5, [sp, #4]
    mov	r9, r5
    ldrb	r1, [r3, #15]
    lsl	r0, r1, #25
    lsr	r0, r0, #27
    ldr	r2, [sp, #0]
    add	r0, r2, r0
    add	sl, r0
.L_skip_6:
    movs	r0, #2
    ldrb	r5, [r3, #16]
    and	r0, r5
    ldr	r5, [sp, #0]
    add	r5, sl
    cmp	r0, #0
    beq	.L_skip_9
    ldrb	r0, [r3, #11]
    lsr	r1, r0, #4
    movs	r0, #63
    ldrb	r2, [r3, #12]
    and	r0, r2
    lsl	r0, r0, #4
    orr	r0, r1
    cmp	r5, r0
    ble	.L_skip_9
    ldrh	r5, [r3, #14]
    lsl	r0, r5, #22
    b	.L_skip_10
    .ltorg
.L_skip_9:
    add	r0, r6, #0
    bl	GetSjisGlyphWidth
    ldr	r3, =TextState
    ldrh	r2, [r3, #12]
    lsr	r1, r2, #6
    mov	r6, r9
    add	r4, r6, r0
    cmp	r1, r4
    bge	.L_skip_11
    lsl	r1, r4, #6
    movs	r0, #63
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #12]
.L_skip_11:
    ldrh	r1, [r3, #14]
    lsl	r0, r1, #22
    lsr	r0, r0, #22
    cmp	r0, r5
    bge	.L_skip_12
    ldr	r2, =0x000003FF
    add	r0, r2, #0
    and	r5, r0
    ldr	r6, =0xFFFFFC00
    add	r0, r6, #0
    and	r0, r1
    orr	r0, r5
    strh	r0, [r3, #14]
.L_skip_12:
    mov	r9, r4
    add	r7, #2
.L_skip:
    ldrb	r0, [r7, #0]
    cmp	r0, #0
    beq	.L_skip_13
    b	.L_loop
.L_skip_13:
    ldrh	r1, [r3, #14]
    lsl	r0, r1, #22
.L_skip_10:
    ldrh	r3, [r3, #12]
    orr	r0, r3
    lsr	r0, r0, #6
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
