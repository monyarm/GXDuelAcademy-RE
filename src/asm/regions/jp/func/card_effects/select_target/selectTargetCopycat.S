.file "selectTargetCopycat.S"
.thumb
.balign 4
SelectTargetCopycat:
    push	{r4, r5, lr}
    add	r4, r0, #0
    ldrb	r1, [r4, #0]
    movs	r2, #1
    add	r0, r2, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_2
    sub	r2, #2
    add	r0, r4, #0
    movs	r1, #1
    bl	F_08072D44
    add	r1, r0, #0
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r4, #8]
    and	r0, r2
    strb	r0, [r4, #8]
    cmp	r1, #255
    beq	.L_loc_4
    add	r0, r4, #0
    bl	F_08051680
    b	.L_loc_4
.L_loc_2:
    ldr	r0, .L_data_1
    movs	r3, #248
    lsl	r3, r3, #3
    add	r5, r0, r3
    ldr	r0, [r5, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #24
    cmp	r0, #0
    bne	.L_loc_3
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r4, #8]
    and	r0, r3
    strb	r0, [r4, #8]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    sub	r0, r2, r0
    bl	CountMonsters
    cmp	r0, #0
    beq	.L_loc_4
    ldr	r0, .L_data_2
    bl	AskQuestion
    ldr	r2, [r5, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, .L_data_3
    and	r0, r2
    orr	r0, r1
    str	r0, [r5, #0]
    b	.L_loc_6
    .hword 0x0000
.L_data_1:
    .word EffectContext
.L_data_2:
    .word str_select_opponent_s_monster_to_switch_atk
.L_data_3:
    .word 0xFFFC03FF
.L_loc_3:
    movs	r0, #224
    lsl	r0, r0, #16
    bl	F_08009094
    cmp	r0, #0
    beq	.L_loc_6
    ldr	r0, .L_data_4
    ldr	r1, .L_data_5
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    add	r0, r4, #0
    bl	F_08051680
    cmp	r0, #0
    beq	.L_loc_5
.L_loc_4:
    movs	r0, #1
    b	.L_loc_7
    .hword 0x0000
.L_data_4:
    .word Duelist
.L_data_5:
    .word 0x00005668
.L_loc_5:
    movs	r0, #3
    bl	PlaySfx
.L_loc_6:
    movs	r0, #0
.L_loc_7:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    ldr	r0, .L_data_6
    movs	r1, #248
    lsl	r1, r1, #3
    add	r6, r0, r1
    ldr	r2, [r6, #0]
    lsl	r0, r2, #14
    lsr	r0, r0, #24
    cmp	r0, #1
    beq	.L_loc_10
    cmp	r0, #1
    bgt	.L_loc_8
    cmp	r0, #0
    beq	.L_loc_9
    b	.L_loc_16
.L_data_6:
    .word EffectContext
.L_loc_8:
    cmp	r0, #2
    beq	.L_loc_14
    b	.L_loc_16
.L_loc_9:
    ldr	r0, .L_data_7
    bl	AskQuestion
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r5, #8]
    and	r0, r2
    strb	r0, [r5, #8]
    b	.L_loc_15
.L_data_7:
    .word str_select_monster_to_equip
.L_loc_10:
    ldr	r1, .L_data_8
    movs	r3, #164
    lsl	r3, r3, #1
    add	r1, r1, r3
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_12
    ldr	r0, .L_data_9
    and	r2, r0
    str	r2, [r6, #0]
.L_loc_11:
    movs	r0, #0
    b	.L_loc_17
.L_data_8:
    .word SysState
.L_data_9:
    .word 0xFFFC03FF
.L_loc_12:
    ldr	r0, .L_data_10
    bl	F_08009094
    cmp	r0, #0
    beq	.L_loc_11
    ldr	r0, .L_data_11
    ldr	r1, .L_data_12
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    add	r1, r4, #0
    add	r0, r5, #0
    bl	CanTargetEquip
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_loc_13
    add	r0, r5, #0
    add	r1, r4, #0
    bl	F_08051680
    cmp	r0, #0
    beq	.L_loc_11
    ldr	r2, [r6, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, .L_data_13
    and	r0, r2
    orr	r0, r1
    str	r0, [r6, #0]
    b	.L_loc_11
.L_data_10:
    .word 0x00E000E0
.L_data_11:
    .word Duelist
.L_data_12:
    .word 0x00005668
.L_data_13:
    .word 0xFFFC03FF
.L_loc_13:
    movs	r0, #3
    bl	PlaySfx
    b	.L_loc_11
.L_loc_14:
    ldr	r0, .L_data_14
    ldr	r2, .L_data_15
    add	r1, r0, r2
    ldr	r3, .L_data_16
    add	r2, r0, r3
    movs	r3, #0
    bl	AskMultiple
.L_loc_15:
    ldr	r2, [r6, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, .L_data_17
    and	r0, r2
    orr	r0, r1
    str	r0, [r6, #0]
    b	.L_loc_11
.L_data_14:
    .word str_which_points_will_you_increase_by_700
.L_data_15:
    .word 0x00001D78
.L_data_16:
    .word 0x00001D88
.L_data_17:
    .word 0xFFFC03FF
.L_loc_16:
    ldr	r0, .L_data_18
    ldr	r1, .L_data_19
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    add	r1, #1
    add	r0, r5, #0
    bl	F_08051650
    movs	r0, #1
.L_loc_17:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
.L_data_18:
    .word PromptState
.L_data_19:
    .word PromptState_answer
