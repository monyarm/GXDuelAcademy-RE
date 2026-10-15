.file "_F_0804A598.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    sub	sp, #8
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =EffectContext
    ldr	r1, =0x000007C6
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #127
    beq	.L_skip_3
    cmp	r0, #127
    bgt	.L_skip_4
    cmp	r0, #126
    beq	.L_skip_5
    b	.L_skip_2
    .ltorg
.L_skip_4:
    cmp	r0, #128
    beq	.L_skip_6
    b	.L_skip_2
.L_skip_6:
    movs	r2, #1
    add	r0, r2, #0
    ldrb	r1, [r5, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    b	.L_skip_2
.L_skip_7:
    ldr	r0, =0x0000135D
    movs	r1, #135
    lsl	r1, r1, #1
    str	r1, [sp, #0]
    str	r2, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #32
    bl	ShowConfirmationPrompt
    cmp	r0, #0
    beq	.L_skip_8
    b	.L_skip_2
.L_skip_8:
    movs	r4, #0
    ldr	r6, =TargetSelect
.L_loop:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r1, r1, r0
    movs	r0, #11
    mul	r0, r1
    add	r0, r4, r0
    add	r0, r0, r6
    ldrb	r1, [r0, #0]
    cmp	r1, #255
    beq	.L_skip_9
    movs	r0, #127
    and	r0, r1
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_9
    add	r0, r5, #0
    bl	F_0802A540
    cmp	r0, #0
    bne	.L_skip_10
.L_skip_9:
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop
    ldr	r0, =str_there_is_no_card_that_can_be_the_target
    bl	AskQuestion
    movs	r0, #10
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, =PromptState
    ldr	r1, =0x00000816
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r0, =str_select_monster_to_switch_to_face_down_de
    bl	AskQuestion
.L_loop_2:
    movs	r0, #126
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r0, #224
    lsl	r0, r0, #16
    bl	F_08009094
    cmp	r0, #0
    beq	.L_loop_2
    ldr	r7, =PlayerDuelData
    ldr	r1, =0x00005668
    add	r0, r7, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_12
    movs	r6, #127
    and	r6, r4
    add	r0, r6, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_12
    add	r0, r5, #0
    add	r1, r4, #0
    bl	F_0802A540
    cmp	r0, #0
    beq	.L_skip_12
    movs	r0, #1
    ldrb	r1, [r5, #0]
    and	r0, r1
    movs	r2, #1
    cmp	r0, #0
    beq	.L_skip_13
    ldr	r2, =0x00008001
.L_skip_13:
    add	r1, r4, #0
    add	r0, r2, #0
    bl	F_08022084
    lsl	r0, r6, #2
    add	r0, r0, r6
    lsl	r0, r0, #4
    lsr	r2, r4, #7
    ldr	r1, =0x00002B08
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r7
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    cmp	r0, #0
    bge	.L_skip_14
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    add	r1, r4, #0
    movs	r2, #0
    bl	F_0801A2BC
    b	.L_skip_2
    .ltorg
.L_skip_14:
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    add	r1, r4, #0
    movs	r2, #1
    movs	r3, #0
    bl	F_0801A36C
    b	.L_skip_2
.L_skip_12:
    movs	r0, #3
    bl	F_080E6D88
    b	.L_loop_2
.L_skip_10:
    ldr	r0, =str_will_you_switch_your_opponent_s_face_up
    bl	AskYesOrNoQuestion
    movs	r0, #127
    b	.L_skip_11
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_skip_11:
    add	sp, #8
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, lr}
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r1, [r4, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_15
    b	.L_skip_16
.L_skip_15:
    ldr	r5, =PlayerDuelData
    ldr	r2, =0x0000562E
    add	r0, r5, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    ldrb	r1, [r4, #0]
    lsl	r2, r1, #31
    lsr	r0, r0, #31
    lsr	r1, r2, #31
    cmp	r0, r1
    beq	.L_skip_17
    b	.L_skip_16
.L_skip_17:
    ldr	r0, [r4, #0]
    movs	r1, #252
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #7
    cmp	r0, r1
    beq	.L_skip_18
    b	.L_skip_16
.L_skip_18:
    movs	r0, #30
    ldrb	r1, [r4, #1]
    and	r0, r1
    cmp	r0, #12
    beq	.L_skip_19
    b	.L_skip_16
.L_skip_19:
    ldr	r0, =EffectContext
    ldr	r1, =0x000007C6
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #100
    bne	.L_skip_20
    b	.L_skip_21
.L_skip_20:
    cmp	r0, #100
    bgt	.L_skip_22
    cmp	r0, #20
    bne	.L_skip_23
    b	.L_skip_24
.L_skip_23:
    cmp	r0, #99
    bne	.L_skip_25
    b	.L_skip_26
.L_skip_25:
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_22:
    cmp	r0, #120
    beq	.L_skip_27
    cmp	r0, #120
    bgt	.L_skip_28
    cmp	r0, #110
    beq	.L_skip_29
    b	.L_skip_16
.L_skip_28:
    cmp	r0, #128
    beq	.L_skip_30
    b	.L_skip_16
.L_skip_30:
    bl	F_080E5740
    movs	r1, #6
    bl	F_080F24A4
    add	r0, #1
    strb	r0, [r4, #10]
    movs	r0, #1
    ldrb	r2, [r4, #0]
    and	r0, r2
    movs	r2, #11
    cmp	r0, #0
    beq	.L_skip_31
    ldr	r2, =0x0000800B
.L_skip_31:
    ldrb	r1, [r4, #10]
    add	r0, r2, #0
    bl	F_08022084
    ldrb	r0, [r4, #10]
    sub	r0, #1
    cmp	r0, #5
    bls	.L_skip_32
    b	.L_skip_16
.L_skip_32:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
.L_case:
    movs	r0, #120
    b	.L_return
.L_case_2:
    movs	r0, #110
    b	.L_return
.L_case_3:
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    b	.L_skip_33
.L_case_4:
    ldrb	r4, [r4, #0]
    lsl	r1, r4, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
.L_skip_33:
    movs	r1, #1
    bl	F_0801B28C
    movs	r0, #10
    b	.L_return
.L_case_5:
    movs	r1, #0
    ldrb	r4, [r4, #0]
    lsl	r2, r4, #31
    ldr	r5, =TargetSelect
    movs	r4, #1
    movs	r3, #11
.L_loop_3:
    lsr	r0, r2, #31
    sub	r0, r4, r0
    mul	r0, r3
    add	r0, r1, r0
    add	r0, r0, r5
    ldrb	r0, [r0, #0]
    cmp	r0, #255
    bne	.L_skip_34
    add	r1, #1
    cmp	r1, #4
    ble	.L_loop_3
    movs	r0, #20
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_6:
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r4, [r4, #0]
    lsl	r2, r4, #23
    lsr	r1, r2, #24
    add	r2, r1, #0
    b	.L_skip_35
.L_skip_27:
    lsr	r0, r2, #31
    movs	r1, #1
    movs	r2, #0
    movs	r3, #0
    b	.L_skip_36
.L_skip_29:
    lsr	r1, r2, #31
    movs	r0, #1
    sub	r0, r0, r1
    movs	r1, #1
    movs	r2, #0
    movs	r3, #1
.L_skip_36:
    bl	F_08026A3C
    movs	r0, #10
    b	.L_return
.L_skip_21:
    ldr	r0, =str_select_opponent_s_monster_to_destroy
    bl	AskQuestion
.L_loop_4:
    movs	r0, #99
    b	.L_return
    .ltorg
.L_skip_26:
    movs	r0, #240
    lsl	r0, r0, #16
    bl	F_08009094
    cmp	r0, #0
    beq	.L_loop_4
    ldr	r2, =0x00005668
    add	r0, r5, r2
    ldrb	r1, [r0, #0]
    ldrb	r2, [r4, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldrh	r4, [r4, #0]
    lsl	r2, r4, #23
    lsr	r2, r2, #24
.L_skip_35:
    bl	F_080184C0
    movs	r0, #10
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_24:
    ldr	r0, =str_there_is_no_card_that_can_be_the_target
    bl	AskQuestion
    movs	r0, #10
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_34:
    movs	r0, #100
    b	.L_return
.L_skip_16:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
