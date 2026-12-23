.file "effectDarkMasterZorc.S"
.thumb
EffectDarkMasterZorc:
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    add	r2, r1, #0
    ldr	r0, =EffectContext
    ldr	r1, =EffectContext_handler_step
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    sub	r0, #100
    cmp	r0, #28
    bls	.L_skip
    b	.L_case_2
.L_skip:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_5
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_6
.L_case_6:
    ldrh	r1, [r5, #0]
    lsl	r0, r1, #23
    lsr	r0, r0, #24
    bl	F_08018850
    bl	Random
    movs	r1, #6
    bl	__modsi3
    add	r4, r0, #0
    add	r1, r4, #1
    movs	r0, #1
    ldrb	r5, [r5, #0]
    and	r0, r5
    movs	r2, #11
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r2, =0x0000800B
.L_skip_2:
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r0, r2, #0
    bl	QueueActionParam
    cmp	r4, #5
    bhi	.L_case_2
    lsl	r0, r4, #2
    ldr	r1, =.L_jumptable_2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable_2:
    .word .L_case_7
    .word .L_case_7
    .word .L_case_8
    .word .L_case_8
    .word .L_case_8
    .word .L_case_9
.L_case_7:
    movs	r0, #120
    b	.L_return
.L_case_8:
    movs	r0, #110
    b	.L_return
.L_case_9:
    movs	r0, #100
    b	.L_return
.L_case_5:
    add	r0, r5, #0
    add	r1, r2, #0
    bl	EffectRaigeki
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
.L_case_3:
    ldr	r0, =str_select_opponents_monster_to_destroy
    bl	AskQuestion
.L_loop:
    movs	r0, #111
    b	.L_return
    .ltorg
.L_case_4:
    movs	r0, #240
    lsl	r0, r0, #16
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_loop
    ldr	r0, =Duelist
    ldr	r1, =0x00005668
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r0, #1
    ldrb	r1, [r5, #0]
    and	r0, r1
    movs	r1, #1
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r1, =0x00008001
.L_skip_3:
    add	r0, r1, #0
    add	r1, r4, #0
    movs	r2, #1
    bl	QueueActionParams
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r5, [r5, #0]
    lsl	r2, r5, #23
    lsr	r2, r2, #24
    add	r1, r4, #0
    bl	DestroyCard
    movs	r0, #10
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case:
    bl	CleanupCardActions
    movs	r4, #0
    ldr	r6, =TargetSelect
.L_loop_2:
    ldrb	r0, [r5, #0]
    lsl	r2, r0, #31
    lsr	r1, r2, #31
    movs	r0, #11
    mul	r0, r1
    add	r0, r4, r0
    add	r0, r0, r6
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_4
    lsl	r1, r1, #15
    movs	r0, #65
    orr	r1, r0
    ldrh	r0, [r5, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r3, #0
    bl	SendCardToGraveyard
.L_skip_4:
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop_2
    bl	ProcessCardActions
    movs	r0, #10
    b	.L_return
    .ltorg
.L_case_2:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
