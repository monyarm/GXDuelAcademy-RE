.file "_F_08064FA8.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    mov	sl, r0
    add	r7, r1, #0
    ldr	r0, =PlayerDuelData
    mov	r8, r0
    movs	r4, #127
    add	r0, r7, #0
    and	r0, r4
    lsl	r3, r0, #2
    add	r3, r3, r0
    lsl	r3, r3, #4
    movs	r2, #128
    add	r0, r7, #0
    and	r0, r2
    asr	r0, r0, #7
    ldr	r1, =0x00002B08
    mul	r0, r1
    add	r3, r3, r0
    add	r3, r8
    ldr	r0, [r3, #48]
    lsl	r0, r0, #12
    lsr	r1, r0, #24
    and	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #23
    mov	ip, r2
    add	r0, r1, #0
    add	r6, r4, #0
    and	r6, r0
    ldrh	r0, [r3, #36]
    lsl	r2, r0, #17
    add	r0, r3, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r5, r1, #31
    lsl	r0, r0, #26
    lsr	r0, r0, #31
    mov	r9, r0
    add	r3, #60
    ldrb	r4, [r3, #0]
    ldr	r0, =card_number_to_id
    lsr	r2, r2, #16
    add	r2, r2, r0
    ldrh	r1, [r2, #0]
    ldr	r0, =0x00001494
    cmp	r1, r0
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    cmp	r1, r0
    bgt	.L_skip_3
    sub	r0, #161
    cmp	r1, r0
    bne	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    cmp	r1, r0
    bgt	.L_skip_6
    sub	r0, #158
    cmp	r1, r0
    bne	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    cmp	r1, r0
    bgt	.L_skip_9
    sub	r0, #207
    cmp	r1, r0
    bne	.L_skip_10
    b	.L_skip_11
.L_skip_10:
    add	r0, #156
    cmp	r1, r0
    bne	.L_skip_12
    b	.L_skip_11
.L_skip_12:
    b	.L_skip_13
    .ltorg
.L_skip_9:
    ldr	r0, =0x00001370
    cmp	r1, r0
    bne	.L_skip_14
    b	.L_skip_11
.L_skip_14:
    add	r0, #128
    cmp	r1, r0
    beq	.L_skip_5
    b	.L_skip_13
    .ltorg
.L_skip_6:
    ldr	r0, =0x00001451
    cmp	r1, r0
    bne	.L_skip_15
    b	.L_skip_16
.L_skip_15:
    cmp	r1, r0
    bgt	.L_skip_17
    sub	r0, #75
    cmp	r1, r0
    bne	.L_skip_18
    b	.L_skip_19
.L_skip_18:
    add	r0, #74
    cmp	r1, r0
    bne	.L_skip_20
    b	.L_skip_21
.L_skip_20:
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_17:
    ldr	r0, =0x00001485
    cmp	r1, r0
    bne	.L_skip_22
    b	.L_skip_23
.L_skip_22:
    cmp	r1, r0
    bgt	.L_skip_24
    sub	r0, #49
    b	.L_skip_25
    .ltorg
.L_skip_24:
    ldr	r0, =0x00001491
    b	.L_skip_26
    .ltorg
.L_skip_3:
    ldr	r0, =0x000015EE
    cmp	r1, r0
    bne	.L_skip_27
    b	.L_skip_2
.L_skip_27:
    cmp	r1, r0
    bgt	.L_skip_28
    sub	r0, #169
    cmp	r1, r0
    bne	.L_skip_29
    b	.L_skip_2
.L_skip_29:
    cmp	r1, r0
    bgt	.L_skip_30
    sub	r0, #147
    cmp	r1, r0
    bne	.L_skip_31
    b	.L_skip_2
.L_skip_31:
    add	r0, #142
    b	.L_skip_26
    .ltorg
.L_skip_30:
    ldr	r0, =0x00001578
    cmp	r1, r0
    bne	.L_skip_32
    b	.L_skip_33
.L_skip_32:
    cmp	r1, r0
    bgt	.L_skip_34
    sub	r0, #43
    b	.L_skip_25
    .ltorg
.L_skip_34:
    movs	r0, #173
    lsl	r0, r0, #5
    b	.L_skip_26
.L_skip_28:
    ldr	r0, =0x000016FE
    cmp	r1, r0
    bne	.L_skip_35
    b	.L_skip_33
.L_skip_35:
    cmp	r1, r0
    bgt	.L_skip_36
    sub	r0, #199
    cmp	r1, r0
    bne	.L_skip_37
    b	.L_skip_33
.L_skip_37:
    add	r0, #14
    b	.L_skip_25
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_36:
    ldr	r0, =0x00001757
    cmp	r1, r0
    bne	.L_skip_38
    b	.L_skip_33
.L_skip_38:
    cmp	r1, r0
    bgt	.L_skip_39
    sub	r0, #31
.L_skip_26:
    cmp	r1, r0
    bne	.L_skip_40
    b	.L_skip_2
.L_skip_40:
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_39:
    ldr	r0, =0x0000191D
.L_skip_25:
    cmp	r1, r0
    bne	.L_skip_41
    b	.L_skip_33
.L_skip_41:
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r0, #127
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r3, #128
    add	r0, r7, #0
    and	r0, r3
    asr	r0, r0, #7
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r8
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    lsl	r3, r3, #16
    ldr	r0, =0x0000562E
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r3, r3, #23
    lsr	r0, r0, #31
    cmp	r3, r0
    beq	.L_skip_19
    b	.L_skip_13
.L_skip_19:
    cmp	r6, #5
    beq	.L_skip_42
    b	.L_skip_13
.L_skip_42:
    cmp	r5, #0
    bne	.L_skip_43
    b	.L_skip_13
.L_skip_43:
    add	r0, r7, #0
    movs	r1, #31
    bl	F_0800E158
    lsl	r0, r0, #16
.L_loop:
    cmp	r0, #0
    bne	.L_skip_44
    b	.L_skip_45
.L_skip_44:
    b	.L_skip_13
    .ltorg
.L_skip_11:
    movs	r3, #127
    add	r0, r4, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r4, r0
    lsl	r0, r4, #16
    lsr	r0, r0, #23
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r8
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #0
    beq	.L_skip_46
    b	.L_skip_13
.L_skip_46:
    cmp	r6, #5
    beq	.L_skip_47
    b	.L_skip_13
.L_skip_47:
    ldr	r0, =0x0000562E
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    cmp	ip, r0
    bne	.L_skip_13
    b	.L_skip_42
    .ltorg
.L_skip_8:
    cmp	r6, #5
    bne	.L_skip_13
    ldr	r0, =0x0000562E
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    cmp	ip, r0
    bne	.L_skip_13
    b	.L_skip_42
    .ltorg
.L_skip_23:
    cmp	r6, #0
    bne	.L_skip_13
    ldr	r0, =0x0000562E
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    cmp	ip, r0
    bne	.L_skip_13
    cmp	r5, #0
    beq	.L_skip_13
    mov	r0, sl
    add	r1, r7, #0
    movs	r2, #2
    bl	F_08031174
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_21:
    ldr	r0, =0x0000562E
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    cmp	ip, r0
    bne	.L_skip_13
    cmp	r6, #0
    bne	.L_skip_13
    cmp	r5, #0
    beq	.L_skip_13
    mov	r0, r9
    b	.L_loop
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    ldr	r0, =0x0000562E
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    cmp	ip, r0
    bne	.L_skip_13
    cmp	r6, #0
    bne	.L_skip_13
    cmp	r5, #0
    beq	.L_skip_13
    mov	r0, r9
    cmp	r0, #0
    bne	.L_skip_45
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_33:
    ldr	r0, =0x0000562E
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    cmp	ip, r0
    bne	.L_skip_13
    cmp	r6, #0
    bne	.L_skip_13
    cmp	r5, #0
    bne	.L_skip_45
    b	.L_skip_13
    .ltorg
.L_skip_2:
    cmp	r6, #5
    bne	.L_skip_13
    ldr	r0, =0x0000562E
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    cmp	ip, r0
    bne	.L_skip_13
    cmp	r5, #0
    beq	.L_skip_13
    add	r0, r7, #0
    movs	r1, #31
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_13
.L_skip_45:
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_13:
    movs	r0, #0
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
