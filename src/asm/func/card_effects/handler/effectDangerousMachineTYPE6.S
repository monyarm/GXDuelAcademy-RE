.file "effectDangerousMachineTYPE6.S"
.thumb
EffectDangerousMachineTYPE6:
    push	{r4, r5, lr}
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r1, [r4, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_15
    b	.L_skip_16
.L_skip_15:
    ldr	r5, =Duelist
    ldr	r2, =TargetSelect - Duelist + TargetSelect_unk_1E_0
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
    ldr	r1, =EffectContext_handler_step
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
    bl	Random
    movs	r1, #6
    bl	__modsi3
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
    bl	QueueActionParam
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
    bl	DrawCards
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
    ldr	r0, =str_select_opponents_monster_to_destroy
    bl	AskQuestion
.L_loop_4:
    movs	r0, #99
    b	.L_return
    .ltorg
.L_skip_26:
    movs	r0, #240
    lsl	r0, r0, #16
    bl	PickFieldLocation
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
    bl	DestroyCard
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
