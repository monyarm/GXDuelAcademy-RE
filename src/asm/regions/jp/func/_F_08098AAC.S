.file "_F_08098AAC.S"
.thumb
.balign 4
F_08098AAC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    add	r7, r0, #0
    ldr	r4, .L_data_1
    ldrb	r0, [r4, #30]
    mov	r9, r0
    ldrh	r1, [r4, #30]
    lsr	r5, r1, #8
    lsl	r0, r0, #1
    add	r0, r9
    lsl	r0, r0, #1
    add	r0, #2
    mov	r8, r0
    lsl	r0, r5, #3
    sub	r0, r0, r5
    lsl	r0, r0, #1
    add	r0, #2
    mov	sl, r0
    add	r0, r4, #0
    add	r0, #34
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    str	r0, [sp, #0]
    movs	r0, #18
    movs	r1, #8
    bl	F_080DEE70
    ldr	r2, .L_data_2
    ldr	r0, .L_data_3
    movs	r1, #7
    ldrb	r0, [r0, #0]
    and	r1, r0
    neg	r1, r1
    lsr	r1, r1, #31
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r2, #8]
    and	r0, r3
    orr	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #8]
    ldr	r3, .L_data_4
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r1, r1, r0
    add	r1, r1, r3
    ldr	r0, [r1, #0]
    str	r0, [r2, #4]
    movs	r0, #16
    ldrb	r1, [r4, #29]
    orr	r0, r1
    strb	r0, [r4, #29]
    b	.L_loc_49
    .hword 0x0000
.L_data_1:
    .word DuelFieldState
.L_data_2:
    .word TextState
.L_data_3:
    .word SaveData
.L_data_4:
    .word font_desc_glyphs
.L_loc_2:
    ldrb	r0, [r7, #0]
    cmp	r0, #36
    beq	.L_loc_13
    cmp	r0, #36
    bgt	.L_loc_5
    cmp	r0, #35
    beq	.L_loc_7
    cmp	r0, #0
    bne	.L_loc_3
    b	.L_loc_20
.L_loc_3:
    cmp	r0, #10
    bne	.L_loc_4
    b	.L_loc_21
.L_loc_4:
    b	.L_loc_32
.L_loc_5:
    cmp	r0, #64
    bne	.L_loc_6
    b	.L_loc_22
.L_loc_6:
    b	.L_loc_32
.L_loc_7:
    add	r7, #1
    ldrb	r0, [r7, #0]
    cmp	r0, #110
    beq	.L_loc_9
    cmp	r0, #110
    bgt	.L_loc_8
    cmp	r0, #107
    beq	.L_loc_12
    b	.L_loc_48
.L_loc_8:
    cmp	r0, #114
    beq	.L_loc_11
    b	.L_loc_48
.L_loc_9:
    mov	r2, r9
    cmp	r2, #0
    bgt	.L_loc_10
    b	.L_loc_48
.L_loc_10:
    b	.L_loc_21
.L_loc_11:
    ldr	r1, .L_data_5
    movs	r0, #128
    ldrb	r2, [r1, #29]
    orr	r0, r2
    strb	r0, [r1, #29]
.L_loc_12:
    ldr	r2, .L_data_5
    movs	r0, #64
    ldrb	r3, [r2, #29]
    orr	r0, r3
    strb	r0, [r2, #29]
    add	r0, r7, #1
    str	r0, [r2, #36]
    b	.L_loc_44
.L_data_5:
    .word DuelFieldState
.L_loc_13:
    add	r7, #1
    ldrb	r0, [r7, #0]
    cmp	r0, #102
    beq	.L_loc_15
    cmp	r0, #102
    bgt	.L_loc_14
    cmp	r0, #70
    beq	.L_loc_17
    b	.L_loc_48
.L_loc_14:
    cmp	r0, #116
    beq	.L_loc_18
    b	.L_loc_48
.L_loc_15:
    add	r7, #1
    ldrb	r1, [r7, #0]
    sub	r1, #48
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r6, r0, #1
    add	r0, r6, #0
    sub	r0, #48
    add	r7, #1
    ldrb	r1, [r7, #0]
    add	r6, r1, r0
    ldr	r2, .L_data_6
    mov	ip, r2
    ldrh	r4, [r2, #28]
    lsl	r2, r4, #20
    lsr	r1, r2, #20
    movs	r0, #127
    and	r0, r1
    cmp	r6, r0
    bne	.L_loc_16
    b	.L_loc_48
.L_loc_16:
    add	r0, r1, #0
    ldr	r2, .L_data_7
    and	r2, r0
    ldr	r3, .L_data_8
    add	r0, r3, #0
    and	r0, r4
    orr	r0, r2
    movs	r1, #248
    lsl	r1, r1, #4
    and	r2, r1
    movs	r1, #127
    and	r6, r1
    orr	r2, r6
    and	r0, r3
    orr	r0, r2
    mov	r2, ip
    strh	r0, [r2, #28]
    b	.L_loc_48
    .hword 0x0000
.L_data_6:
    .word DuelFieldState
.L_data_7:
    .word 0x00000F7F
.L_data_8:
    .word 0xFFFFF000
.L_loc_17:
    add	r7, #1
    ldrb	r1, [r7, #0]
    sub	r1, #48
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r6, r0, #1
    add	r0, r6, #0
    sub	r0, #48
    add	r7, #1
    ldrb	r3, [r7, #0]
    add	r6, r3, r0
    ldr	r0, .L_data_9
    mov	ip, r0
    ldrh	r3, [r0, #28]
    lsl	r0, r3, #20
    lsr	r0, r0, #20
    ldr	r1, .L_data_10
    and	r1, r0
    ldr	r4, .L_data_11
    add	r2, r4, #0
    and	r2, r3
    orr	r2, r1
    movs	r3, #248
    lsl	r3, r3, #4
    and	r3, r1
    movs	r0, #127
    and	r6, r0
    orr	r3, r6
    and	r2, r4
    add	r7, #1
    ldrb	r1, [r7, #0]
    sub	r1, #48
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r6, r0, #1
    add	r0, r6, #0
    sub	r0, #48
    add	r7, #1
    ldrb	r1, [r7, #0]
    add	r6, r1, r0
    orr	r2, r3
    movs	r0, #255
    and	r3, r0
    movs	r0, #15
    and	r6, r0
    lsl	r0, r6, #8
    orr	r3, r0
    and	r2, r4
    orr	r2, r3
    mov	r3, ip
    strh	r2, [r3, #28]
    b	.L_loc_48
.L_data_9:
    .word DuelFieldState
.L_data_10:
    .word 0x00000F7F
.L_data_11:
    .word 0xFFFFF000
.L_loc_18:
    add	r7, #1
    ldrb	r1, [r7, #0]
    sub	r1, #48
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r6, r0, #1
    add	r0, r6, #0
    sub	r0, #48
    add	r7, #1
    ldrb	r1, [r7, #0]
    add	r6, r1, r0
    ldr	r2, .L_data_12
    mov	ip, r2
    ldrh	r4, [r2, #28]
    lsl	r1, r4, #20
    lsr	r0, r1, #28
    cmp	r6, r0
    bne	.L_loc_19
    b	.L_loc_48
.L_loc_19:
    lsr	r0, r1, #20
    ldr	r2, .L_data_13
    and	r2, r0
    ldr	r3, .L_data_14
    add	r1, r3, #0
    and	r1, r4
    orr	r1, r2
    movs	r0, #255
    and	r2, r0
    movs	r0, #15
    and	r6, r0
    lsl	r0, r6, #8
    orr	r2, r0
    and	r1, r3
    orr	r1, r2
    mov	r3, ip
    strh	r1, [r3, #28]
    b	.L_loc_48
    .hword 0x0000
.L_data_12:
    .word DuelFieldState
.L_data_13:
    .word 0x00000F7F
.L_data_14:
    .word 0xFFFFF000
.L_loc_20:
    ldr	r0, .L_data_15
    movs	r1, #64
    ldrb	r2, [r0, #29]
    orr	r1, r2
    movs	r2, #32
    orr	r1, r2
    strb	r1, [r0, #29]
    b	.L_loc_48
.L_data_15:
    .word DuelFieldState
.L_loc_21:
    movs	r3, #2
    mov	r8, r3
    movs	r0, #14
    add	sl, r0
    movs	r1, #0
    mov	r9, r1
    add	r5, #1
    b	.L_loc_48
.L_loc_22:
    ldrb	r0, [r7, #1]
    sub	r0, #48
    cmp	r0, #22
    bhi	.L_loc_29
    lsl	r0, r0, #2
    ldr	r1, .L_data_16
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000
.L_data_16:
    .word .L_data_17
.L_data_17:
    .word .L_loc_28
    .word .L_loc_26
    .word .L_loc_25
    .word .L_loc_29
    .word .L_loc_29
    .word .L_loc_23
    .word .L_loc_24
    .word .L_loc_29
    .word .L_loc_29
    .word .L_loc_29
    .word .L_loc_29
    .word .L_loc_29
    .word .L_loc_29
    .word .L_loc_29
    .word .L_loc_29
    .word .L_loc_29
    .word .L_loc_29
    .word .L_loc_29
    .word .L_loc_29
    .word .L_loc_29
    .word .L_loc_29
    .word .L_loc_29
    .word .L_loc_27
.L_loc_23:
    movs	r2, #10
    str	r2, [sp, #0]
    b	.L_loc_31
.L_loc_24:
    movs	r3, #5
    str	r3, [sp, #0]
    b	.L_loc_31
.L_loc_25:
    movs	r0, #3
    b	.L_loc_30
.L_loc_26:
    movs	r1, #8
    str	r1, [sp, #0]
    b	.L_loc_31
.L_loc_27:
    movs	r2, #7
    str	r2, [sp, #0]
    b	.L_loc_31
.L_loc_28:
    movs	r3, #1
    str	r3, [sp, #0]
    b	.L_loc_31
.L_loc_29:
    movs	r0, #15
.L_loc_30:
    str	r0, [sp, #0]
.L_loc_31:
    ldr	r1, .L_data_18
    add	r1, #34
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    ldr	r3, [sp, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
    b	.L_loc_47
    .hword 0x0000   @ pad
.L_data_18:
    .word DuelFieldState
.L_loc_32:
    ldrb	r2, [r7, #0]
    lsl	r1, r2, #24
    cmp	r1, #0
    blt	.L_loc_37
    lsr	r0, r1, #24
    cmp	r0, #32
    bne	.L_loc_33
    mov	r3, r9
    cmp	r3, #0
    bne	.L_loc_33
    b	.L_loc_48
.L_loc_33:
    add	r0, r7, #0
    bl	F_080DE75C
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #1
    add	r1, r8
    cmp	r1, #144
    ble	.L_loc_34
    movs	r0, #2
    mov	r8, r0
    movs	r1, #14
    add	sl, r1
    movs	r2, #0
    mov	r9, r2
    add	r5, #1
.L_loc_34:
    cmp	r5, #3
    bgt	.L_loc_35
    cmp	r5, #3
    bne	.L_loc_36
    mov	r3, r9
    cmp	r3, #25
    bne	.L_loc_36
.L_loc_35:
    ldr	r2, .L_data_19
    movs	r0, #128
    ldrb	r1, [r2, #29]
    orr	r0, r1
    movs	r1, #64
    orr	r0, r1
    strb	r0, [r2, #29]
    str	r7, [r2, #36]
    mov	r3, r9
    lsl	r1, r3, #24
    b	.L_loc_45
    .hword 0x0000   @ pad
.L_data_19:
    .word DuelFieldState
.L_loc_36:
    ldrb	r0, [r7, #0]
    ldr	r3, .L_data_20
    mov	r1, r8
    mov	r2, sl
    bl	F_080DFB58
    ldrb	r0, [r7, #0]
    movs	r2, #192
    lsl	r2, r2, #4
    add	r1, r2, #0
    ldr	r3, [sp, #0]
    orr	r3, r1
    mov	r1, r8
    mov	r2, sl
    bl	F_080DFB58
    movs	r3, #6
    add	r8, r3
    movs	r0, #1
    add	r9, r0
    mov	r0, r8
    add	r0, #6
    cmp	r0, #143
    ble	.L_loc_48
    movs	r1, #2
    mov	r8, r1
    movs	r2, #14
    add	sl, r2
    movs	r3, #0
    mov	r9, r3
    add	r5, #1
    b	.L_loc_48
.L_data_20:
    .word 0x00002C0B
.L_loc_37:
    lsl	r4, r0, #8
    ldrb	r0, [r7, #1]
    orr	r4, r0
    add	r1, r7, #2
    mov	r2, r8
    add	r2, #24
    ldrb	r3, [r7, #2]
    cmp	r3, #64
    bne	.L_loc_39
.L_loc_38:
    add	r1, #2
    ldrb	r0, [r1, #0]
    cmp	r0, #64
    beq	.L_loc_38
.L_loc_39:
    ldrb	r3, [r1, #0]
    lsl	r0, r3, #8
    ldrb	r1, [r1, #1]
    orr	r0, r1
    cmp	r2, #143
    ble	.L_loc_41
    bl	IsLineStartForbidden
    cmp	r0, #0
    bne	.L_loc_40
    add	r0, r4, #0
    bl	IsLineEndForbidden
    cmp	r0, #0
    beq	.L_loc_41
.L_loc_40:
    movs	r0, #2
    mov	r8, r0
    movs	r1, #14
    add	sl, r1
    movs	r2, #0
    mov	r9, r2
    add	r5, #1
.L_loc_41:
    mov	r0, r8
    add	r0, #12
    cmp	r0, #143
    ble	.L_loc_42
    movs	r3, #2
    mov	r8, r3
    movs	r0, #14
    add	sl, r0
    movs	r1, #0
    mov	r9, r1
    add	r5, #1
.L_loc_42:
    cmp	r5, #3
    bgt	.L_loc_43
    cmp	r5, #3
    bne	.L_loc_46
    mov	r2, r9
    cmp	r2, #23
    bne	.L_loc_46
.L_loc_43:
    ldr	r2, .L_data_21
    movs	r0, #128
    ldrb	r3, [r2, #29]
    orr	r0, r3
    movs	r1, #64
    orr	r0, r1
    strb	r0, [r2, #29]
    str	r7, [r2, #36]
.L_loc_44:
    mov	r0, r9
    lsl	r1, r0, #24
.L_loc_45:
    lsr	r1, r1, #24
    lsl	r0, r5, #24
    lsr	r0, r0, #16
    orr	r1, r0
    strh	r1, [r2, #30]
    b	.L_loc_51
    .hword 0x0000   @ pad
.L_data_21:
    .word DuelFieldState
.L_loc_46:
    ldr	r3, .L_data_22
    add	r0, r4, #0
    mov	r1, r8
    mov	r2, sl
    bl	F_080DFB34
    movs	r1, #192
    lsl	r1, r1, #4
    add	r0, r1, #0
    ldr	r3, [sp, #0]
    orr	r3, r0
    add	r0, r4, #0
    mov	r1, r8
    mov	r2, sl
    bl	F_080DFB34
    movs	r2, #12
    add	r8, r2
    movs	r3, #2
    add	r9, r3
    mov	r0, r8
    add	r0, #12
    cmp	r0, #143
    ble	.L_loc_47
    mov	r8, r3
    movs	r0, #14
    add	sl, r0
    movs	r1, #0
    mov	r9, r1
    add	r5, #1
.L_loc_47:
    add	r7, #1
.L_loc_48:
    add	r7, #1
.L_loc_49:
    ldrb	r0, [r7, #0]
    cmp	r0, #0
    beq	.L_loc_50
    b	.L_loc_2
.L_loc_50:
    ldr	r2, .L_data_23
    str	r7, [r2, #36]
    mov	r3, r9
    lsl	r1, r3, #24
    lsr	r1, r1, #24
    lsl	r0, r5, #24
    lsr	r0, r0, #16
    orr	r1, r0
    strh	r1, [r2, #30]
    movs	r0, #64
    ldrb	r1, [r2, #29]
    orr	r0, r1
    movs	r1, #32
    orr	r0, r1
    strb	r0, [r2, #29]
.L_loc_51:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000
.L_data_22:
    .word 0x00002C0B
.L_data_23:
    .word DuelFieldState
