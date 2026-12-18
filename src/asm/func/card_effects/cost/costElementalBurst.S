.file "costElementalBurst.S"
.thumb
CostElementalBurst:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #256
    add	r6, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r4, r0, r1
    ldrh	r2, [r4, #0]
    lsl	r0, r2, #22
    lsr	r0, r0, #24
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r0, #2
    beq	.L_skip_5
    b	.L_skip_4
.L_skip_3:
    ldr	r1, =str_select_6_d_7_monsters_in_the_list_to_off
    mov	r0, sp
    movs	r2, #4
    bl	F_080E1FF0
    mov	r0, sp
    bl	AskQuestion
    ldrh	r2, [r4, #0]
    lsl	r1, r2, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFC03
    and	r0, r2
    orr	r0, r1
    strh	r0, [r4, #0]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #6
    movs	r1, #0
    bl	ClearZoneEffects
    movs	r5, #0
    ldr	r7, =TargetSelect
.L_loop:
    ldrb	r3, [r6, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    movs	r1, #11
    mul	r0, r1
    add	r0, r5, r0
    add	r0, r0, r7
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_6
    ldrh	r0, [r6, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r4, #0
    movs	r1, #3
    bl	F_08010814
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_6
    add	r0, r4, #0
    bl	RemoveCardFromEffectRegister
.L_skip_6:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop
    ldr	r5, =EffectContext
    ldrh	r6, [r6, #0]
    lsr	r1, r6, #1
    movs	r2, #251
    lsl	r2, r2, #3
    add	r0, r5, r2
    strb	r1, [r0, #0]
    ldr	r4, =DuelState + 0x24
    movs	r0, #0
    movs	r1, #4
    add	r2, r4, #0
    movs	r3, #6
    bl	InitEffectDialogue
    add	r2, r4, #0
    sub	r2, #36
    movs	r0, #63
    ldrb	r3, [r2, #31]
    and	r0, r3
    strb	r0, [r2, #31]
    sub	r4, #4
    movs	r0, #4
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #248
    lsl	r0, r0, #3
    add	r5, r5, r0
    ldrh	r2, [r5, #0]
    lsl	r1, r2, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFC03
    and	r0, r2
    orr	r0, r1
    strh	r0, [r5, #0]
    b	.L_skip_4
    .ltorg
.L_skip_5:
    bl	CleanupCardActions
    movs	r5, #0
.L_loop_2:
    ldr	r1, =DuelState
    lsl	r0, r5, #2
    add	r0, r0, r1
    ldr	r0, [r0, #36]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    ldrb	r2, [r6, #0]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r2, #129
    orr	r1, r2
    ldrh	r3, [r6, #0]
    lsl	r2, r3, #23
    lsr	r2, r2, #24
    bl	SendCardToGraveyard
    add	r5, #1
    cmp	r5, #3
    ble	.L_loop_2
    bl	ProcessCardActions
    movs	r0, #1
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r0, #0
.L_skip_7:
    add	sp, #256
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
