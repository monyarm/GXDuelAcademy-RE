.file "_F_080E06F8.S"
.thumb
F_080E06F8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    add	r4, r3, #0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    str	r2, [sp, #0]
    movs	r2, #8
    mov	sl, r2
    add	r6, r0, #0
    mov	r8, r1
    mov	r9, r6
    str	r4, [sp, #4]
    movs	r7, #0
    ldr	r1, =TextState
    movs	r0, #63
    ldrh	r3, [r1, #12]
    and	r0, r3
    strh	r0, [r1, #12]
    ldr	r0, =~TextState_bottom_MASK
    ldrh	r2, [r1, #14]
    and	r0, r2
    strh	r0, [r1, #14]
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop_2:
    ldrb	r0, [r4, #0]
    cmp	r0, #10
    beq	.L_skip_2
    cmp	r0, #10
    bgt	.L_skip_3
    ldr	r2, =TextState
    cmp	r0, #9
    beq	.L_skip_4
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r2, =TextState
    cmp	r0, #13
    bne	.L_skip_5
.L_skip_2:
    mov	r6, r9
    ldr	r1, =TextState
    ldrb	r3, [r1, #15]
    lsl	r0, r3, #25
    lsr	r0, r0, #27
    add	r0, sl
    add	r8, r0
    add	r2, r1, #0
.L_skip_4:
    add	r4, #1
.L_skip_5:
    movs	r0, #1
    ldrb	r1, [r2, #16]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_6
    movs	r5, #0
    add	r0, r4, #0
    str	r2, [sp, #8]
    bl	GetAsciiWordLength
    add	r0, r6, r0
    ldr	r2, [sp, #8]
    ldrh	r2, [r2, #10]
    lsl	r1, r2, #20
    lsr	r1, r1, #22
    cmp	r0, r1
    ble	.L_skip_7
    cmp	r7, #63
    bhi	.L_skip_7
    movs	r5, #1
.L_skip_7:
    ldrb	r0, [r4, #0]
    bl	GetCharacterWidth
    add	r0, r6, r0
    ldr	r2, =TextState
    ldrh	r3, [r2, #10]
    lsl	r1, r3, #20
    lsr	r1, r1, #22
    cmp	r0, r1
    ble	.L_skip_8
    movs	r5, #1
.L_skip_8:
    cmp	r5, #0
    beq	.L_skip_6
    mov	r6, r9
    ldrb	r1, [r2, #15]
    lsl	r0, r1, #25
    lsr	r0, r0, #27
    add	r0, sl
    add	r8, r0
.L_skip_6:
    movs	r0, #2
    ldrb	r3, [r2, #16]
    and	r0, r3
    mov	r5, r8
    add	r5, sl
    cmp	r0, #0
    beq	.L_skip_9
    ldrb	r0, [r2, #11]
    lsr	r1, r0, #4
    movs	r0, #63
    ldrb	r3, [r2, #12]
    and	r0, r3
    lsl	r0, r0, #4
    orr	r0, r1
    cmp	r5, r0
    ble	.L_skip_9
    ldr	r1, [sp, #4]
    sub	r0, r4, r1
    b	.L_skip_10
    .ltorg
.L_skip_9:
    movs	r0, #1
    ldrb	r2, [r2, #16]
    and	r0, r2
    mov	r2, sl
    add	r7, r6, r2
    cmp	r0, #0
    beq	.L_skip_11
    cmp	r6, r9
    bne	.L_skip_11
    ldrb	r3, [r4, #0]
    cmp	r3, #32
    bne	.L_skip_11
.L_loop:
    add	r4, #1
    ldrb	r0, [r4, #0]
    cmp	r0, #32
    beq	.L_loop
.L_skip_11:
    ldrb	r0, [r4, #0]
    add	r1, r6, #0
    mov	r2, r8
    ldr	r3, [sp, #0]
    bl	DrawDebugCharacter
    ldr	r3, =TextState
    ldrh	r2, [r3, #12]
    lsr	r0, r2, #6
    add	r1, r7, #0
    cmp	r0, r1
    bge	.L_skip_12
    lsl	r1, r1, #6
    movs	r0, #63
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #12]
.L_skip_12:
    ldrh	r1, [r3, #14]
    lsl	r0, r1, #22
    lsr	r0, r0, #22
    cmp	r0, r5
    bge	.L_skip_13
    ldr	r2, =0x000003FF
    add	r0, r2, #0
    and	r5, r0
    ldr	r2, =0xFFFFFC00
    add	r0, r2, #0
    and	r0, r1
    orr	r0, r5
    strh	r0, [r3, #14]
.L_skip_13:
    add	r6, r7, #0
    ldrb	r7, [r4, #0]
    add	r4, #1
.L_skip:
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    beq	.L_skip_14
    b	.L_loop_2
.L_skip_14:
    ldr	r3, [sp, #4]
    sub	r0, r4, r3
.L_skip_10:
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
