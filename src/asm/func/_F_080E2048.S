.file "_F_080E2048.S"
.thumb
F_080E2048:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    mov	r8, r2
    ldr	r2, [sp, #28]
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    mov	r9, r3
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    add	r6, r0, #0
    add	r4, r1, #0
    b	.L_skip
.L_loop_3:
    cmp	r0, #64
    bne	.L_skip_2
    mov	r0, r9
    cmp	r0, #0
    bne	.L_skip_2
    add	r4, #2
    b	.L_skip
.L_skip_2:
    ldrb	r1, [r4, #0]
    cmp	r1, #37
    bne	.L_skip_3
    ldrb	r0, [r4, #1]
    cmp	r0, #100
    bne	.L_skip_4
    movs	r0, #0
    strb	r0, [r6, #0]
    add	r4, #2
    mov	r0, r8
    cmp	r0, #9
    ble	.L_skip_5
    cmp	r2, #0
    beq	.L_skip_5
    add	r0, r6, #0
    mov	r1, r8
    bl	StringConcatenateWithInt
    b	.L_skip_6
.L_skip_5:
.ifdef REGION_JP
    ldr	r1, =SaveData
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
.else
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
.endif
    bne	.L_skip_7
    add	r0, r6, #0
    mov	r1, r8
    bl	AppendFullWidthNumber
    b	.L_skip_6
    .ltorg
.L_skip_7:
    add	r0, r6, #0
    mov	r1, r8
    bl	StringConcatenateWithInt
.L_skip_6:
    ldrb	r1, [r4, #0]
    cmp	r1, #64
    bne	.L_skip_8
    mov	r0, r9
    cmp	r0, #0
    bne	.L_skip_8
    b	.L_skip_9
.L_skip_4:
    sub	r0, #48
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #9
    bhi	.L_skip_3
    ldrb	r1, [r4, #2]
    cmp	r1, #100
    bne	.L_skip_3
    mov	r0, r8
    movs	r5, #0
    ldrb	r7, [r4, #1]
    add	r4, #3
    cmp	r0, #0
    ble	.L_skip_10
.L_loop:
    movs	r1, #10
    bl	__divsi3
    add	r5, #1
    cmp	r0, #0
    bgt	.L_loop
.L_skip_10:
    add	r0, r7, #0
    sub	r0, #48
    cmp	r5, r0
    bge	.L_skip_11
    movs	r1, #32
    sub	r5, r0, r5
.L_loop_2:
    strb	r1, [r6, #0]
    add	r6, #1
    sub	r5, #1
    cmp	r5, #0
    bne	.L_loop_2
.L_skip_11:
    movs	r0, #0
    strb	r0, [r6, #0]
    add	r0, r6, #0
    mov	r1, r8
    bl	StringConcatenateWithInt
    mov	r0, r9
    cmp	r0, #0
    bne	.L_skip_8
    ldrb	r1, [r4, #0]
    cmp	r1, #64
    bne	.L_skip_8
.L_skip_9:
    add	r4, #2
.L_skip_8:
    add	r0, r6, #0
    add	r1, r4, #0
    bl	StrCat
    b	.L_return
.L_skip_3:
    ldrb	r0, [r4, #0]
    strb	r0, [r6, #0]
    add	r4, #1
    add	r6, #1
.L_skip:
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    bne	.L_loop_3
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
