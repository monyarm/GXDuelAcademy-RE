.file "_F_0806359C.S"
.thumb
F_0806359C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    mov	r9, r0
    ldr	r1, .L_pool
    ldr	r0, .L_pool_2
    add	r0, r0, r1
    mov	r8, r0
    ldrh	r2, [r0, #0]
    lsl	r0, r2, #17
    lsr	r0, r0, #24
    cmp	r0, #1
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    cmp	r0, #1
    bgt	.L_skip_3
    cmp	r0, #0
    beq	.L_skip_4
    b	.L_skip_5
.L_pool:
    .word PlayerDuelData
.L_pool_2:
    .word 0x00005632
.L_skip_3:
    cmp	r0, #3
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    cmp	r0, #4
    bne	.L_skip_8
    b	.L_skip_9
.L_skip_8:
    b	.L_skip_5
.L_skip_4:
    ldr	r3, .L_pool_3
    ldr	r0, .L_pool_4
    ldr	r0, [r0, #0]
    lsl	r4, r0, #11
    lsr	r1, r4, #24
    movs	r6, #127
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    movs	r5, #128
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r7, .L_pool_5
    mul	r0, r7
    add	r1, r1, r0
    ldr	r0, .L_pool_6
    add	r1, r1, r0
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, .L_pool_7
    cmp	r1, r0
    beq	.L_skip_10
    ldr	r0, .L_pool_8
    cmp	r1, r0
    beq	.L_skip_11
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_3:
    .word card_number_to_id
.L_pool_4:
    .word UnkRam_02020C20
.L_pool_5:
    .word 0x00002B08
.L_pool_6:
    .word PlayerDuelData
.L_pool_7:
    .word 0x000016CB
.L_pool_8:
    .word 0x000017E3
.L_skip_10:
    lsr	r1, r4, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    ldr	r2, .L_pool_9
    add	r1, r1, r2
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    movs	r0, #1
    mov	r3, r9
    and	r0, r3
    lsl	r0, r0, #7
    and	r0, r5
    cmp	r1, r0
    beq	.L_skip_13
    b	.L_skip_12
.L_skip_13:
    lsr	r1, r4, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    ldr	r0, .L_pool_9
    add	r1, r1, r0
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    bge	.L_skip_14
    b	.L_skip_12
.L_skip_14:
    add	r1, r2, #0
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    ldr	r2, .L_pool_9
    add	r1, r1, r2
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    blt	.L_skip_15
    b	.L_skip_12
.L_skip_15:
    lsr	r0, r4, #24
    movs	r1, #19
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_16
    b	.L_skip_12
.L_skip_16:
    ldr	r0, .L_pool_10
    mov	r3, r8
    ldrh	r3, [r3, #0]
    and	r0, r3
    movs	r6, #192
    lsl	r6, r6, #1
    add	r1, r6, #0
    orr	r0, r1
    mov	r1, r8
    b	.L_skip_17
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_9:
    .word PlayerDuelData
.L_pool_10:
    .word 0xFFFF807F
.L_skip_11:
    lsr	r1, r4, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    ldr	r2, .L_pool_11
    add	r1, r1, r2
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    movs	r0, #1
    mov	r3, r9
    and	r0, r3
    lsl	r0, r0, #7
    and	r0, r5
    cmp	r1, r0
    bne	.L_skip_12
    lsr	r1, r4, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    ldr	r0, .L_pool_11
    add	r1, r1, r0
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    blt	.L_skip_12
    add	r1, r2, #0
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    ldr	r2, .L_pool_11
    add	r1, r1, r2
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_12
    lsr	r0, r4, #24
    movs	r1, #19
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_12
    movs	r4, #0
    movs	r5, #0
.L_loop_2:
    movs	r6, #0
    add	r3, r5, #1
    mov	r8, r3
    cmp	r4, #0
    bne	.L_skip_18
    ldr	r7, .L_pool_11
    movs	r0, #11
    mul	r5, r0
.L_loop:
    add	r0, r6, r5
    ldr	r2, .L_pool_12
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_19
    movs	r1, #127
    and	r1, r3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r3, #7
    ldr	r1, .L_pool_13
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r7
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_19
    add	r0, r3, #0
    movs	r1, #6
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_19
    add	r4, #1
.L_skip_19:
    add	r6, #1
    cmp	r6, #4
    bgt	.L_skip_18
    cmp	r4, #0
    beq	.L_loop
.L_skip_18:
    mov	r5, r8
    cmp	r5, #1
    bgt	.L_skip_20
    cmp	r4, #0
    beq	.L_loop_2
.L_skip_20:
    cmp	r4, #0
    ble	.L_skip_12
    ldr	r3, .L_pool_11
    ldr	r6, .L_pool_14
    add	r0, r3, r6
    ldr	r1, .L_pool_15
    ldrh	r2, [r0, #0]
    and	r1, r2
    movs	r3, #192
    lsl	r3, r3, #1
    add	r2, r3, #0
    orr	r1, r2
    strh	r1, [r0, #0]
    b	.L_skip_21
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_11:
    .word PlayerDuelData
.L_pool_12:
    .word 0x00005610
.L_pool_13:
    .word 0x00002B08
.L_pool_14:
    .word 0x00005632
.L_pool_15:
    .word 0xFFFF807F
.L_skip_12:
    ldr	r2, [pc, #28]
    ldr	r6, .L_pool_16
    add	r2, r2, r6
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #17
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #7
    ldr	r0, .L_pool_17
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_21
    .hword 0x0000
    movs	r2, #80
    lsl	r2, r0, #8
.L_pool_16:
    .word 0x00005632
.L_pool_17:
    .word 0xFFFF807F
.L_skip_2:
    movs	r5, #0
    movs	r0, #11
    mov	r1, r9
    mul	r1, r0
    mov	sl, r1
.L_loop_4:
    movs	r6, #0
    add	r2, r5, #1
    mov	r8, r2
    mov	r3, sl
    add	r0, r5, r3
    ldr	r1, .L_pool_18
    add	r7, r0, r1
.L_loop_3:
    ldrb	r4, [r7, #0]
    cmp	r4, #255
    beq	.L_skip_22
    add	r0, r5, #0
    add	r1, r6, #0
    movs	r2, #10
    bl	F_0800E09C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_22
    add	r0, r4, #0
    bl	F_0801FC5C
    cmp	r0, #0
    bne	.L_skip_22
    movs	r0, #98
    mov	r2, r9
    cmp	r2, #0
    beq	.L_skip_23
    ldr	r0, .L_pool_19
.L_skip_23:
    add	r1, r4, #0
    bl	F_08022084
.L_skip_22:
    add	r6, #1
    cmp	r6, #4
    ble	.L_loop_3
    mov	r5, r8
    cmp	r5, #1
    ble	.L_loop_4
    ldr	r2, .L_pool_20
    ldr	r3, .L_pool_21
    add	r2, r2, r3
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #17
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #7
    ldr	r0, .L_pool_22
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_21
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_18:
    .word TargetSelect
.L_pool_19:
    .word 0x00008062
.L_pool_20:
    .word PlayerDuelData
.L_pool_21:
    .word 0x00005632
.L_pool_22:
    .word 0xFFFF807F
.L_skip_7:
    mov	r6, r9
    cmp	r6, #0
    beq	.L_skip_24
    ldr	r0, .L_pool_23
    ldr	r1, .L_pool_24
    add	r0, r0, r1
    movs	r1, #1
    strh	r1, [r0, #0]
    b	.L_skip_25
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_23:
    .word PromptState
.L_pool_24:
    .word 0x00000816
.L_skip_24:
    ldr	r0, .L_pool_25
    bl	AskYesOrNoQuestion
.L_skip_25:
    ldr	r2, .L_pool_26
    ldr	r3, .L_pool_27
    add	r2, r2, r3
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #17
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #7
    ldr	r0, .L_pool_28
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_21
.L_pool_25:
    .word str_this_card_destroyed_your_opponent_s_mons
.L_pool_26:
    .word PlayerDuelData
.L_pool_27:
    .word 0x00005632
.L_pool_28:
    .word 0xFFFF807F
.L_skip_9:
    ldr	r0, [pc, #252]
    ldr	r6, .L_pool_29
    add	r0, r0, r6
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_26
    b	.L_skip_27
.L_skip_26:
    ldr	r4, .L_pool_30
    ldr	r1, [r4, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    mov	r0, r9
    bl	F_0801AA84
    movs	r0, #59
    mov	r1, r9
    cmp	r1, #0
    beq	.L_skip_28
    ldr	r0, .L_pool_31
.L_skip_28:
    ldr	r1, [r4, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    movs	r2, #10
    bl	DrawDialogueNumber
    movs	r0, #60
    mov	r2, r9
    cmp	r2, #0
    beq	.L_skip_29
    ldr	r0, .L_pool_32
.L_skip_29:
    ldr	r1, [r4, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    movs	r2, #12
    bl	DrawDialogueNumber
    movs	r0, #60
    mov	r3, r9
    cmp	r3, #0
    beq	.L_skip_30
    ldr	r0, .L_pool_32
.L_skip_30:
    ldr	r1, [r4, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    movs	r2, #19
    bl	DrawDialogueNumber
    movs	r0, #9
    neg	r0, r0
    ldrb	r6, [r4, #0]
    and	r0, r6
    strb	r0, [r4, #0]
    movs	r1, #255
    lsl	r1, r1, #5
    add	r0, r1, #0
    ldrh	r2, [r4, #2]
    orr	r0, r2
    strh	r0, [r4, #2]
    movs	r5, #0
    add	r3, r4, #0
    add	r3, #92
    movs	r0, #1
    mov	r6, r9
    sub	r0, r0, r6
    movs	r1, #11
    mul	r1, r0
    ldr	r2, .L_pool_33
    ldr	r6, .L_pool_34
    add	r0, r2, r6
    add	r2, r1, r0
.L_loop_5:
    add	r1, r5, r3
    ldrb	r0, [r2, #0]
    strb	r0, [r1, #0]
    add	r2, #1
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop_5
    ldr	r0, .L_pool_33
    ldr	r1, .L_pool_35
    add	r2, r0, r1
    ldr	r0, [r2, #0]
    ldr	r1, .L_pool_36
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #9
    orr	r0, r1
    str	r0, [r2, #0]
    ldr	r2, .L_pool_33
    ldr	r3, .L_pool_37
    add	r1, r2, r3
    ldr	r0, .L_pool_38
    ldrh	r6, [r1, #0]
    and	r0, r6
    strh	r0, [r1, #0]
    movs	r0, #4
    ldrb	r1, [r4, #0]
    orr	r0, r1
    strb	r0, [r4, #0]
    mov	r2, r9
    cmp	r2, #0
    beq	.L_skip_21
    bl	F_08071AF8
    mov	r0, sp
    ldrb	r1, [r0, #0]
    bl	F_080719C4
    bl	F_08071B84
    mov	r0, sp
    ldrb	r1, [r0, #1]
    lsl	r1, r1, #5
    ldr	r0, .L_pool_39
    ldrh	r3, [r4, #2]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r4, #2]
    mov	r0, sp
    ldrb	r1, [r0, #2]
    lsl	r1, r1, #31
    lsr	r1, r1, #31
    movs	r0, #2
    neg	r0, r0
    ldrb	r6, [r4, #0]
    and	r0, r6
    orr	r0, r1
    strb	r0, [r4, #0]
    b	.L_skip_21
    ldrb	r0, [r2, #3]
    lsl	r2, r0, #8
.L_pool_29:
    .word 0x00000816
.L_pool_30:
    .word UnkRam_02020C20
.L_pool_31:
    .word 0x0000803B
.L_pool_32:
    .word 0x0000803C
.L_pool_33:
    .word PlayerDuelData
.L_pool_34:
    .word 0x00005610
.L_pool_35:
    .word 0x00005630
.L_pool_36:
    .word 0xFF807FFF
.L_pool_37:
    .word 0x00005632
.L_pool_38:
    .word 0xFFFF807F
.L_pool_39:
    .word 0xFFFFE01F
.L_skip_27:
    movs	r0, #60
    mov	r1, r9
    cmp	r1, #0
    beq	.L_skip_31
    ldr	r0, .L_pool_40
.L_skip_31:
    ldr	r4, .L_pool_41
    ldr	r1, [r4, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    movs	r2, #10
    bl	DrawDialogueNumber
    movs	r0, #59
    mov	r2, r9
    cmp	r2, #0
    beq	.L_skip_32
    ldr	r0, .L_pool_42
.L_skip_32:
    ldr	r1, [r4, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    movs	r2, #12
    bl	DrawDialogueNumber
    ldr	r0, .L_pool_43
    mov	r3, r8
    ldrh	r3, [r3, #0]
    and	r0, r3
    movs	r1, #128
    orr	r0, r1
    mov	r6, r8
    strh	r0, [r6, #0]
    b	.L_skip_21
.L_pool_40:
    .word 0x0000803C
.L_pool_41:
    .word UnkRam_02020C20
.L_pool_42:
    .word 0x0000803B
.L_pool_43:
    .word 0xFFFF807F
.L_skip_5:
    ldr	r0, [pc, #48]
    ldr	r1, .L_pool_45
    add	r2, r0, r1
    ldr	r0, [r2, #0]
    ldr	r1, .L_pool_46
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
    orr	r0, r1
    str	r0, [r2, #0]
    ldr	r2, .L_pool_44
    ldr	r3, .L_pool_47
    add	r1, r2, r3
    ldr	r0, .L_pool_48
    ldrh	r6, [r1, #0]
    and	r0, r6
.L_skip_17:
    strh	r0, [r1, #0]
.L_skip_21:
    movs	r0, #0
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
.L_pool_44:
    .word PlayerDuelData
.L_pool_45:
    .word 0x00005630
.L_pool_46:
    .word 0xFF807FFF
.L_pool_47:
    .word 0x00005632
.L_pool_48:
    .word 0xFFFF807F
