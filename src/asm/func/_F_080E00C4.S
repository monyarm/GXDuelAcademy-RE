.file "_F_080E00C4.S"
.thumb
F_080E00C4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #20
    add	r5, r3, #0
    ldr	r2, [sp, #52]
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    str	r2, [sp, #0]
    ldr	r4, =font_desc_height
    ldr	r3, =TextState
    ldrb	r6, [r3, #8]
    lsl	r2, r6, #30
    lsr	r2, r2, #31
    lsl	r2, r2, #2
    add	r2, r2, r4
    ldr	r2, [r2, #0]
    str	r2, [sp, #4]
    mov	r8, r0
    mov	sl, r1
    str	r0, [sp, #8]
    movs	r0, #63
    ldrh	r1, [r3, #12]
    and	r0, r1
    strh	r0, [r3, #12]
    ldr	r0, =~TextState_bottom_MASK
    ldrh	r2, [r3, #14]
    and	r0, r2
    strh	r0, [r3, #14]
    ldrb	r0, [r5, #0]
    add	r7, r3, #0
    cmp	r0, #0
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    lsl	r0, r0, #24
    cmp	r0, #0
    blt	.L_skip_3
    ldrb	r2, [r5, #0]
    add	r1, r2, #0
    b	.L_skip_4
    .ltorg
.L_skip_3:
    ldrb	r0, [r5, #0]
    lsl	r1, r0, #8
    ldrb	r4, [r5, #1]
    orr	r1, r4
    add	r2, r0, #0
.L_skip_4:
    add	r3, r1, #0
    movs	r0, #0
    ldrsb	r0, [r5, r0]
    ldrb	r1, [r5, #0]
    cmp	r0, #0
    blt	.L_skip_5
    movs	r0, #1
    ldrsb	r0, [r5, r0]
    cmp	r0, #0
    blt	.L_skip_6
    ldrb	r0, [r5, #1]
    b	.L_skip_7
.L_skip_6:
    ldrb	r6, [r5, #1]
    lsl	r0, r6, #8
    ldrb	r4, [r5, #2]
    b	.L_skip_8
.L_skip_5:
    movs	r0, #2
    ldrsb	r0, [r5, r0]
    cmp	r0, #0
    blt	.L_skip_9
    ldrb	r0, [r5, #2]
    b	.L_skip_7
.L_skip_9:
    ldrb	r6, [r5, #2]
    lsl	r0, r6, #8
    ldrb	r4, [r5, #3]
.L_skip_8:
    orr	r0, r4
.L_skip_7:
    add	r6, r0, #0
    add	r0, r2, #0
    cmp	r0, #10
    beq	.L_skip_10
    cmp	r0, #10
    bgt	.L_skip_11
    cmp	r0, #9
    beq	.L_skip_12
    b	.L_skip_13
.L_skip_11:
    cmp	r2, #13
    beq	.L_skip_10
    cmp	r2, #64
    beq	.L_skip_14
    b	.L_skip_13
.L_skip_10:
    ldr	r6, [sp, #8]
    mov	r8, r6
    ldrb	r1, [r7, #15]
    lsl	r0, r1, #25
    lsr	r0, r0, #27
    ldr	r2, [sp, #4]
    add	r0, r2, r0
    add	sl, r0
    b	.L_skip_12
.L_skip_14:
    cmp	r6, #57
    bgt	.L_skip_12
    cmp	r6, #48
    blt	.L_skip_12
    add	r5, #1
.L_skip_12:
    add	r5, #1
    b	.L_skip_15
.L_skip_13:
    lsl	r0, r1, #24
    cmp	r0, #0
    blt	.L_skip_16
    ldrb	r4, [r7, #8]
    lsl	r0, r4, #30
    lsr	r0, r0, #31
    add	r0, #5
    b	.L_skip_17
.L_skip_16:
    movs	r0, #2
    ldrb	r1, [r7, #8]
    and	r0, r1
    add	r0, #10
.L_skip_17:
    str	r0, [sp, #12]
    movs	r0, #1
    ldrb	r2, [r7, #16]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_18
    b	.L_skip_19
.L_skip_18:
    movs	r4, #0
    mov	r9, r4
    movs	r0, #0
    ldrsb	r0, [r5, r0]
    cmp	r0, #0
    blt	.L_skip_20
    add	r0, r5, #0
    str	r3, [sp, #16]
    bl	GetAsciiWordLength
    add	r1, r0, #0
    ldrb	r7, [r7, #8]
    lsl	r0, r7, #30
    lsr	r0, r0, #31
    add	r0, #5
    mul	r1, r0
    ldr	r3, [sp, #16]
    b	.L_skip_21
.L_skip_20:
    movs	r0, #2
    ldrb	r7, [r7, #8]
    and	r0, r7
    add	r1, r0, #0
    add	r1, #10
.L_skip_21:
    ldr	r4, =TextState
    ldrh	r2, [r4, #10]
    lsl	r0, r2, #20
    lsr	r0, r0, #22
    mov	r2, r8
    add	r7, r2, r1
    cmp	r7, r0
    ble	.L_skip_22
    movs	r0, #1
    mov	r9, r0
.L_skip_22:
    cmp	r3, #128
    bls	.L_skip_23
    add	r0, r3, #0
    bl	IsLineEndForbidden
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_23
    ldrb	r1, [r4, #8]
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    add	r0, #5
    cmp	r6, #128
    bls	.L_skip_24
    lsl	r0, r0, #1
.L_skip_24:
    add	r1, r7, r0
    ldrh	r4, [r4, #10]
    lsl	r0, r4, #20
    lsr	r0, r0, #22
    cmp	r1, r0
    ble	.L_skip_23
    movs	r2, #1
    mov	r9, r2
.L_skip_23:
    add	r3, r6, #0
    movs	r0, #0
    ldrsb	r0, [r5, r0]
    movs	r4, #1
    cmp	r0, #0
    bge	.L_skip_25
    movs	r4, #2
.L_skip_25:
    add	r2, r5, r4
    b	.L_skip_26
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop:
    add	r0, r5, r4
    movs	r1, #0
    ldrsb	r1, [r0, r1]
    add	r2, r0, #0
    cmp	r1, #0
    blt	.L_skip_27
    ldrb	r0, [r2, #0]
    b	.L_skip_28
.L_skip_27:
    ldrb	r6, [r2, #0]
    lsl	r0, r6, #8
    ldrb	r1, [r2, #1]
    orr	r0, r1
.L_skip_28:
    add	r3, r0, #0
.L_skip_26:
    ldrb	r0, [r2, #0]
    cmp	r0, #0
    beq	.L_skip_29
    movs	r0, #0
    cmp	r3, #13
    beq	.L_skip_30
    cmp	r3, #13
    ble	.L_skip_31
    cmp	r3, #64
    bne	.L_skip_32
    add	r4, #2
    b	.L_skip_33
.L_skip_31:
    cmp	r3, #10
    bgt	.L_skip_32
    cmp	r3, #9
    blt	.L_skip_32
.L_skip_30:
    add	r4, #1
    b	.L_skip_33
.L_skip_32:
    movs	r0, #1
.L_skip_33:
    cmp	r0, #1
    bne	.L_loop
.L_skip_29:
    cmp	r3, #128
    bls	.L_skip_34
    movs	r1, #2
    ldr	r2, =TextState
    ldrb	r2, [r2, #8]
    and	r1, r2
    add	r1, #10
    add	r1, r7, r1
    ldr	r4, =TextState
    ldrh	r4, [r4, #10]
    lsl	r0, r4, #20
    lsr	r0, r0, #22
    cmp	r1, r0
    ble	.L_skip_34
    add	r0, r3, #0
    bl	IsLineStartForbidden
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_34
    movs	r6, #1
    mov	r9, r6
.L_skip_34:
    ldr	r7, =TextState
    mov	r0, r9
    cmp	r0, #0
    beq	.L_skip_35
    ldr	r1, [sp, #8]
    mov	r8, r1
    add	r2, r7, #0
    ldrb	r2, [r2, #15]
    lsl	r0, r2, #25
    lsr	r0, r0, #27
    ldr	r4, [sp, #4]
    add	r0, r4, r0
    add	sl, r0
.L_skip_35:
    ldr	r6, [sp, #8]
    cmp	r8, r6
    bne	.L_skip_19
    ldrb	r0, [r5, #0]
    cmp	r0, #32
    bne	.L_skip_19
.L_loop_2:
    add	r5, #1
    ldrb	r1, [r5, #0]
    cmp	r1, #32
    beq	.L_loop_2
.L_skip_19:
    movs	r0, #0
    ldrsb	r0, [r5, r0]
    cmp	r0, #0
    blt	.L_skip_36
    add	r5, #1
    b	.L_skip_37
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_36:
    add	r5, #2
.L_skip_37:
    ldrh	r2, [r7, #12]
    lsr	r0, r2, #6
    ldr	r3, [sp, #12]
    add	r3, r8
    cmp	r0, r3
    bge	.L_skip_38
    lsl	r1, r3, #6
    movs	r0, #63
    and	r0, r2
    orr	r0, r1
    strh	r0, [r7, #12]
.L_skip_38:
    ldrh	r2, [r7, #14]
    lsl	r0, r2, #22
    lsr	r0, r0, #22
    ldr	r1, [sp, #4]
    add	r1, sl
    cmp	r0, r1
    bge	.L_skip_39
    ldr	r4, =0x000003FF
    add	r0, r4, #0
    and	r1, r0
    ldr	r6, =0xFFFFFC00
    add	r0, r6, #0
    and	r0, r2
    orr	r0, r1
    strh	r0, [r7, #14]
.L_skip_39:
    mov	r8, r3
.L_skip_15:
    ldr	r0, [sp, #0]
    cmp	r0, #0
    beq	.L_skip_40
    ldr	r1, =TextState
    ldrh	r4, [r1, #14]
    lsl	r3, r4, #22
    ldrb	r2, [r1, #11]
    lsr	r0, r2, #4
    movs	r1, #63
    ldr	r6, =TextState
    ldrb	r6, [r6, #12]
    and	r1, r6
    lsl	r1, r1, #4
    lsr	r2, r3, #22
    orr	r1, r0
    cmp	r2, r1
    bls	.L_skip_40
    add	r1, r2, #0
    ldr	r0, [sp, #4]
    sub	r1, r1, r0
    ldr	r2, =0x000003FF
    add	r0, r2, #0
    and	r1, r0
    ldr	r6, =0xFFFFFC00
    add	r0, r6, #0
    and	r0, r4
    orr	r0, r1
    strh	r0, [r7, #14]
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_40:
    ldrb	r0, [r5, #0]
    cmp	r0, #0
    beq	.L_skip_2
    b	.L_skip
.L_skip_2:
    ldrh	r1, [r7, #14]
    lsl	r0, r1, #22
    ldrh	r7, [r7, #12]
    orr	r0, r7
    lsr	r0, r0, #6
    add	sp, #20
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
