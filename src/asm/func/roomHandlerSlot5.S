.file "roomHandlerSlot5.S"
.thumb
RoomHandlerSlot5:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    sub	sp, #16
    ldr	r0, =0x03000040
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r7, [r0, #0]
    ldrb	r2, [r7, #12]
    lsl	r1, r2, #1
    add	r0, r7, #0
    add	r0, #36
    add	r0, r0, r1
    ldrh	r2, [r0, #0]
    ldr	r0, =exam_offset_table
    lsl	r3, r2, #2
    add	r0, r3, r0
    ldr	r1, [r0, #0]
    ldr	r0, =exam_data
    add	r1, r1, r0
    mov	r9, r1
    ldr	r5, =0x00000544
    add	r4, r7, r5
    movs	r0, #64
    ldrb	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    add	r5, #1
    add	r2, r7, r5
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, =BaseMemoryAddr
    add	r0, r3, r0
    ldr	r2, =0x00005B20
    add	r0, r0, r2
    ldrb	r3, [r0, #0]
    orr	r1, r3
    strb	r1, [r0, #0]
    movs	r0, #64
    ldrb	r5, [r4, #0]
    orr	r0, r5
    strb	r0, [r4, #0]
    movs	r0, #0
    b	.L_skip_2
    .ltorg
.L_skip:
    strh	r2, [r7, #30]
    movs	r3, #15
    mov	r0, r9
    ldrh	r0, [r0, #0]
    lsr	r1, r0, #12
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r7, #16]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r7, #16]
    mov	r5, r9
    ldrh	r5, [r5, #0]
    lsr	r1, r5, #8
    and	r1, r3
    lsl	r1, r1, #4
    movs	r2, #15
    and	r0, r2
    orr	r0, r1
    strb	r0, [r7, #16]
    mov	r1, r9
    ldrh	r1, [r1, #0]
    lsr	r0, r1, #4
    and	r0, r3
    movs	r2, #152
    lsl	r2, r2, #2
    add	r1, r7, r2
    strh	r0, [r1, #0]
    movs	r0, #127
    ldrb	r3, [r4, #0]
    and	r0, r3
    strb	r0, [r4, #0]
    ldrb	r5, [r7, #16]
    lsl	r0, r5, #28
    lsr	r0, r0, #28
    cmp	r0, #1
    bne	.L_skip_3
    movs	r5, #0
    mov	r0, r9
    ldrh	r1, [r0, #2]
    cmp	r1, #0
    beq	.L_skip_3
    sub	r2, #8
    add	r4, r7, r2
    mov	r3, r9
    ldr	r0, =0x0000025A
    add	r2, r7, r0
.L_loop:
    add	r0, r5, #1
    strh	r0, [r4, #0]
    strh	r1, [r2, #0]
    add	r3, #2
    add	r2, #2
    add	r5, r0, #0
    cmp	r5, #3
    bhi	.L_skip_3
    ldrh	r1, [r3, #2]
    cmp	r1, #0
    bne	.L_loop
.L_skip_3:
    mov	r1, r9
    ldrh	r1, [r1, #0]
    lsr	r6, r1, #4
    movs	r0, #15
    and	r6, r0
    cmp	r6, #0
    bne	.L_skip_4
    movs	r6, #1
.L_skip_4:
    movs	r5, #0
    ldr	r2, =0x00000262
    add	r0, r7, r2
.L_loop_2:
    strh	r5, [r0, #0]
    add	r0, #2
    add	r5, #1
    cmp	r5, #3
    bls	.L_loop_2
    movs	r5, #0
    ldr	r3, =0x00000262
    add	r3, r3, r7
    mov	r8, r3
.L_loop_3:
    bl	F_080E5740
    add	r1, r6, #0
    bl	BiosMod
    add	r4, r0, #0
    bl	F_080E5740
    add	r1, r6, #0
    bl	BiosMod
    lsl	r4, r4, #1
    add	r4, r8
    ldrh	r2, [r4, #0]
    lsl	r0, r0, #1
    add	r0, r8
    ldrh	r1, [r0, #0]
    strh	r1, [r4, #0]
    strh	r2, [r0, #0]
    add	r5, #1
    ldr	r0, =0x000001F3
    cmp	r5, r0
    bls	.L_loop_3
    movs	r5, #0
    ldrb	r2, [r7, #16]
    add	r0, #111
    add	r1, r7, r0
.L_loop_4:
    ldrh	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_skip_5
    strh	r5, [r7, #32]
.L_skip_5:
    add	r1, #2
    add	r5, #1
    cmp	r5, #3
    bls	.L_loop_4
    lsl	r0, r2, #24
    lsr	r0, r0, #28
    cmp	r0, #2
    beq	.L_skip_6
    cmp	r0, #3
    beq	.L_skip_7
    b	.L_skip_8
    .ltorg
.L_skip_6:
    movs	r5, #0
    movs	r1, #152
    lsl	r1, r1, #2
    add	r0, r7, r1
    ldrh	r2, [r0, #0]
    cmp	r5, r2
    bcs	.L_skip_8
    add	r2, r0, #0
    ldr	r3, =0x00000262
    add	r1, r7, r3
.L_loop_5:
    ldrh	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_skip_9
    mov	r3, r9
    ldrh	r0, [r3, #10]
    b	.L_skip_10
    .ltorg
.L_skip_9:
    ldrh	r3, [r1, #0]
    lsl	r0, r3, #1
    add	r0, r9
    ldrh	r0, [r0, #10]
.L_skip_10:
    strh	r0, [r1, #26]
    add	r1, #2
    add	r5, #1
    ldrh	r0, [r2, #0]
    cmp	r5, r0
    bcc	.L_loop_5
    b	.L_skip_8
.L_skip_7:
    movs	r5, #0
    movs	r1, #152
    lsl	r1, r1, #2
    add	r0, r7, r1
    ldrh	r2, [r0, #0]
    cmp	r5, r2
    bcs	.L_skip_8
    movs	r2, #250
    lsl	r2, r2, #4
    add	r1, r0, #0
    movs	r3, #159
    lsl	r3, r3, #2
    add	r0, r7, r3
.L_loop_6:
    strh	r2, [r0, #0]
    add	r0, #2
    add	r5, #1
    ldrh	r3, [r1, #0]
    cmp	r5, r3
    bcc	.L_loop_6
.L_skip_8:
    movs	r0, #1
.L_skip_2:
    add	sp, #16
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    push	{r4, r5, r6, r7, lr}
    movs	r7, #0
    ldr	r0, =0x03000040
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r4, [r0, #0]
    ldr	r2, =0x00000544
    add	r6, r4, r2
    movs	r0, #64
    ldrb	r1, [r6, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_11
    ldrb	r0, [r4, #12]
    add	r0, #1
    bl	F_080A56B4
    movs	r0, #30
    strh	r0, [r4, #8]
    movs	r0, #64
    ldrb	r2, [r6, #0]
    orr	r0, r2
    strb	r0, [r6, #0]
.L_skip_11:
    ldr	r0, =0x0000053E
    add	r5, r4, r0
    ldrh	r0, [r5, #0]
    cmp	r0, #1
    beq	.L_skip_12
    cmp	r0, #1
    bgt	.L_skip_13
    cmp	r0, #0
    beq	.L_skip_14
    b	.L_skip_15
    .ltorg
.L_skip_13:
    cmp	r0, #2
    beq	.L_skip_16
    cmp	r0, #3
    beq	.L_skip_17
    b	.L_skip_15
.L_skip_14:
    bl	F_080A57F0
    cmp	r0, #1
    bne	.L_skip_18
    movs	r0, #30
    strh	r0, [r4, #8]
    b	.L_skip_19
.L_skip_12:
    ldrh	r0, [r4, #8]
    sub	r0, #1
    strh	r0, [r4, #8]
    lsl	r0, r0, #16
    cmp	r0, #0
    ble	.L_skip_20
    movs	r1, #18
    ldrsh	r6, [r4, r1]
    movs	r2, #8
    ldrsh	r0, [r4, r2]
    movs	r5, #30
    sub	r0, r5, r0
    movs	r2, #20
    ldrsh	r1, [r4, r2]
    mul	r0, r1
    movs	r1, #30
    bl	BiosDiv
    cmp	r6, r0
    ble	.L_skip_21
    ldrh	r0, [r4, #18]
    b	.L_skip_22
.L_skip_21:
    movs	r1, #8
    ldrsh	r0, [r4, r1]
    sub	r0, r5, r0
    movs	r2, #20
    ldrsh	r1, [r4, r2]
    mul	r0, r1
    movs	r1, #30
    bl	BiosDiv
.L_skip_22:
    strh	r0, [r4, #18]
    bl	F_080A55B0
    strh	r6, [r4, #18]
    b	.L_skip_18
.L_skip_20:
    ldrh	r0, [r4, #20]
    strh	r0, [r4, #18]
    movs	r0, #128
    ldrb	r1, [r6, #0]
    orr	r0, r1
    strb	r0, [r6, #0]
    b	.L_skip_19
.L_skip_16:
    bl	F_080A5838
    cmp	r0, #1
    bne	.L_skip_18
.L_skip_19:
    ldrh	r0, [r5, #0]
    add	r0, #1
    strh	r0, [r5, #0]
    b	.L_skip_18
.L_skip_17:
    bl	F_080A5880
    cmp	r0, #1
    bne	.L_skip_18
.L_skip_15:
    movs	r7, #1
.L_skip_18:
    add	r0, r7, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    push	{r4, r5, r6, r7, lr}
    movs	r7, #0
    ldr	r0, =0x03000040
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r5, [r0, #0]
    ldr	r0, =0x00000544
    add	r6, r5, r0
    ldrb	r1, [r6, #0]
    movs	r0, #64
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_23
    movs	r0, #64
    orr	r0, r1
    strb	r0, [r6, #0]
.L_skip_23:
    movs	r0, #15
    ldrb	r1, [r5, #16]
    and	r0, r1
    cmp	r0, #1
    bne	.L_skip_24
    ldr	r0, =0x0000053E
    add	r4, r5, r0
    ldrh	r0, [r4, #0]
    cmp	r0, #0
    beq	.L_skip_25
    cmp	r0, #1
    beq	.L_skip_26
    b	.L_skip_27
    .ltorg
.L_skip_25:
    bl	F_080A50E8
    bl	F_080A5184
    b	.L_skip_28
.L_skip_26:
    bl	F_080A68C4
    bl	F_080A4F50
    strh	r7, [r5, #10]
    movs	r0, #2
    ldrb	r1, [r6, #0]
    orr	r0, r1
    b	.L_skip_29
.L_skip_24:
    cmp	r0, #2
    bne	.L_skip_27
    ldr	r0, =0x0000053E
    add	r4, r5, r0
    ldrh	r0, [r4, #0]
    cmp	r0, #0
    bne	.L_skip_27
    bl	F_080A6850
    bl	F_080A4D14
    bl	F_080A4E40
    strh	r7, [r5, #10]
    movs	r0, #3
    neg	r0, r0
    ldrb	r1, [r6, #0]
    and	r0, r1
.L_skip_29:
    strb	r0, [r6, #0]
.L_skip_28:
    ldrh	r0, [r4, #0]
    add	r0, #1
    strh	r0, [r4, #0]
    b	.L_skip_30
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_27:
    movs	r7, #1
.L_skip_30:
    bl	F_080A55B0
    add	r0, r7, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
