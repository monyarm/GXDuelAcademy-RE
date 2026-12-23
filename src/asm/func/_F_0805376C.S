.file "_F_0805376C.S"
.thumb
F_0805376C:
    push	{r4, r5, r6, lr}
    sub	sp, #128
    add	r5, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r6, r0, r1
    ldr	r0, [r6, #0]
    lsl	r0, r0, #14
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
    cmp	r0, #3
    beq	.L_skip_6
    b	.L_skip_4
.L_skip_3:
    ldr	r0, =str_select_equip_card_to_switch
    bl	AskQuestion
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r5, #8]
    and	r0, r1
    strb	r0, [r5, #8]
    b	.L_skip_7
    .ltorg
.L_skip:
    ldr	r0, =0x000C000C
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_skip_8
    ldr	r0, =Duelist
    ldr	r1, =0x00005668
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    add	r1, r4, #0
    add	r0, r5, #0
    bl	F_0802A8A4
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_9
    movs	r0, #1
    bl	PlaySfx
    add	r0, r5, #0
    add	r1, r4, #0
    bl	AddEffectTarget
    b	.L_skip_7
    .ltorg
.L_skip_9:
    movs	r0, #3
    bl	PlaySfx
    b	.L_skip_8
.L_skip_5:
    ldr	r4, =str_select_monster_to_switch_5_s_7_to
    ldrb	r0, [r5, #9]
    movs	r1, #0
    bl	GetMonsterCardNumber
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    mov	r0, sp
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskQuestion
.L_skip_7:
    ldr	r2, [r6, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r6, #0]
.L_skip_8:
    movs	r0, #0
    b	.L_skip_10
    .ltorg
.L_skip_6:
    ldr	r0, [pc, #4]
    bl	PickFieldLocation
    b	.L_skip_8
    lsl	r0, r4, #3
    lsl	r0, r4, #3
.L_skip_4:
    movs	r0, #1
.L_skip_10:
    add	sp, #128
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
