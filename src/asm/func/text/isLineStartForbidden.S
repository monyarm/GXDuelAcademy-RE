.file "isLineStartForbidden.S"
.thumb
IsLineStartForbidden:
    push	{r4, lr}
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    ldr	r4, =font_codes
    add	r0, r2, #0
    bl	FindGlyph
    lsl	r0, r0, #1
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    add	r2, r1, #0
    ldr	r0, =0x000082A5
    cmp	r1, r0
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    cmp	r1, r0
    bgt	.L_skip_3
    ldr	r0, =0x0000815E
    cmp	r1, r0
    bgt	.L_skip_4
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_5
    b	.L_skip_2
.L_skip_5:
    sub	r0, #24
    cmp	r1, r0
    bne	.L_skip_6
    b	.L_skip_2
.L_skip_6:
    cmp	r1, r0
    bgt	.L_skip_7
    sub	r0, #3
    cmp	r1, r0
    ble	.L_skip_8
    b	.L_skip_9
.L_skip_8:
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_10
    b	.L_skip_9
.L_skip_10:
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r0, =0x00008148
    cmp	r1, r0
    bge	.L_skip_11
    b	.L_skip_9
.L_skip_11:
    add	r0, #1
    cmp	r1, r0
    ble	.L_skip_2
    add	r0, #18
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldr	r0, =0x0000817A
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_13
    sub	r0, #4
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_14
    sub	r0, #12
    b	.L_skip_12
    .ltorg
.L_skip_14:
    ldr	r0, =0x00008178
    b	.L_skip_12
    .ltorg
.L_skip_13:
    ldr	r0, =0x000082A1
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    ble	.L_skip_15
    ldr	r0, =0x000082A3
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, =0x00008344
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_16
    sub	r0, #97
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_17
    sub	r0, #34
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_18
    sub	r0, #26
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_18:
    ldr	r0, =0x000082E1
    b	.L_skip_12
    .ltorg
.L_skip_17:
    ldr	r0, =0x00008340
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_19
    sub	r0, #91
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_19:
    ldr	r0, =0x00008342
    b	.L_skip_12
    .ltorg
.L_skip_16:
    ldr	r0, =0x00008383
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_20
    sub	r0, #59
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    ble	.L_skip_15
    ldr	r0, =0x00008362
    b	.L_skip_12
    .ltorg
.L_skip_20:
    ldr	r0, =0x00008387
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_21
.L_skip_15:
    sub	r0, #2
.L_skip_12:
    cmp	r1, r0
    beq	.L_skip_2
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_21:
    ldr	r0, =0x00008396
    cmp	r2, r0
    bgt	.L_skip_9
    sub	r0, #1
    cmp	r2, r0
    blt	.L_skip_9
.L_skip_2:
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_9:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
