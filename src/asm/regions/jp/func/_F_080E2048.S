.file "_F_080E2048.S"
.thumb
.balign 4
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
    b	.L_loc_15
.L_loc_2:
    cmp	r0, #64
    bne	.L_loc_3
    mov	r0, r9
    cmp	r0, #0
    bne	.L_loc_3
    add	r4, #2
    b	.L_loc_15
.L_loc_3:
    ldrb	r1, [r4, #0]
    cmp	r1, #37
    bne	.L_loc_14
    ldrb	r0, [r4, #1]
    cmp	r0, #100
    bne	.L_loc_7
    movs	r0, #0
    strb	r0, [r6, #0]
    add	r4, #2
    mov	r0, r8
    cmp	r0, #9
    ble	.L_loc_4
    cmp	r2, #0
    beq	.L_loc_4
    add	r0, r6, #0
    mov	r1, r8
    bl	StringConcatenateWithInt
    b	.L_loc_6
.L_loc_4:
    ldr	r1, .L_data_1
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_5
    add	r0, r6, #0
    mov	r1, r8
    bl	F_080E1E44
    b	.L_loc_6
    .hword 0x0000   @ pad
.L_data_1:
    .word SaveData
.L_loc_5:
    add	r0, r6, #0
    mov	r1, r8
    bl	StringConcatenateWithInt
.L_loc_6:
    ldrb	r1, [r4, #0]
    cmp	r1, #64
    bne	.L_loc_13
    mov	r0, r9
    cmp	r0, #0
    bne	.L_loc_13
    b	.L_loc_12
.L_loc_7:
    sub	r0, #48
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #9
    bhi	.L_loc_14
    ldrb	r1, [r4, #2]
    cmp	r1, #100
    bne	.L_loc_14
    mov	r0, r8
    movs	r5, #0
    ldrb	r7, [r4, #1]
    add	r4, #3
    cmp	r0, #0
    ble	.L_loc_9
.L_loc_8:
    movs	r1, #10
    bl	__divsi3
    add	r5, #1
    cmp	r0, #0
    bgt	.L_loc_8
.L_loc_9:
    add	r0, r7, #0
    sub	r0, #48
    cmp	r5, r0
    bge	.L_loc_11
    movs	r1, #32
    sub	r5, r0, r5
.L_loc_10:
    strb	r1, [r6, #0]
    add	r6, #1
    sub	r5, #1
    cmp	r5, #0
    bne	.L_loc_10
.L_loc_11:
    movs	r0, #0
    strb	r0, [r6, #0]
    add	r0, r6, #0
    mov	r1, r8
    bl	StringConcatenateWithInt
    mov	r0, r9
    cmp	r0, #0
    bne	.L_loc_13
    ldrb	r1, [r4, #0]
    cmp	r1, #64
    bne	.L_loc_13
.L_loc_12:
    add	r4, #2
.L_loc_13:
    add	r0, r6, #0
    add	r1, r4, #0
    bl	StrCat
    b	.L_loc_16
.L_loc_14:
    ldrb	r0, [r4, #0]
    strb	r0, [r6, #0]
    add	r4, #1
    add	r6, #1
.L_loc_15:
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    bne	.L_loc_2
.L_loc_16:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000
