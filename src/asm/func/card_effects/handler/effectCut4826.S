.file "effectCut4826.S"
.thumb
EffectCut4826:
@ used only by cut card 4826 (Mystical Refpanel); names from the Konami card id (YGOPRODeck)
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    mov	r8, r0
    add	r7, r1, #0
    movs	r0, #8
    mov	r1, r8
    ldrb	r1, [r1, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r6, =EffectContext
    ldr	r2, =EffectContext_handler_step
    add	r0, r6, r2
    ldrb	r5, [r0, #0]
    cmp	r5, #128
    bne	.L_skip_3
    movs	r0, #253
    lsl	r0, r0, #3
    add	r4, r6, r0
    add	r0, r4, #0
    add	r1, r7, #0
    movs	r2, #24
    bl	F_080E1CBC
    ldrb	r2, [r4, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r1, r1, r0
    movs	r0, #1
    and	r1, r0
    movs	r0, #2
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #0]
    ldr	r3, =Duelist
    ldrh	r4, [r4, #0]
    lsl	r2, r4, #23
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    and	r5, r2
    lsr	r2, r5, #7
    ldr	r0, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	FindCardEffect
    movs	r1, #128
    lsl	r1, r1, #4
    add	r3, r6, r1
    ldr	r2, =card_effect_table
    lsl	r1, r0, #3
    sub	r1, r1, r0
    lsl	r1, r1, #2
    add	r2, #4
    add	r1, r1, r2
    ldr	r0, [r1, #0]
    str	r0, [r3, #0]
.L_skip_3:
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
    ldrh	r7, [r7, #0]
    lsl	r2, r7, #23
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_POT_OF_GREED
    cmp	r1, r0
    beq	.L_skip_4
    cmp	r1, r0
    bgt	.L_skip_5
    sub	r0, #32
    cmp	r1, r0
    beq	.L_skip_4
    cmp	r1, r0
    bgt	.L_skip_6
    movs	r0, #136
    lsl	r0, r0, #5
    cmp	r1, r0
    bgt	.L_skip_2
    sub	r0, #8
    b	.L_skip_7
    .ltorg
.L_skip_6:
    ldr	r0, =CARD_RAIMEI
    cmp	r1, r0
    bgt	.L_skip_2
    sub	r0, #1
.L_skip_7:
    cmp	r1, r0
    blt	.L_skip_2
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r0, =CARD_DELINQUENT_DUO
    cmp	r1, r0
    bgt	.L_skip_8
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_4
    sub	r0, #42
    cmp	r1, r0
    beq	.L_skip_4
    add	r0, #13
    cmp	r1, r0
    beq	.L_skip_4
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    ldr	r0, =CARD_PAINFUL_CHOICE
    cmp	r1, r0
    bne	.L_skip_2
.L_skip_4:
    ldr	r4, =EffectContext
    movs	r2, #128
    lsl	r2, r2, #4
    add	r1, r4, r2
    sub	r2, #24
    add	r0, r4, r2
    ldr	r2, [r1, #0]
    movs	r1, #0
    bl	CallFunctionBxR2
    ldr	r1, =EffectContext_handler_step
    add	r4, r4, r1
    strb	r0, [r4, #0]
    lsl	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip_9
    movs	r0, #1
    mov	r2, r8
    ldrb	r2, [r2, #0]
    and	r0, r2
    movs	r1, #80
    cmp	r0, #0
    beq	.L_skip_10
    ldr	r1, =0x00008050
.L_skip_10:
    add	r0, r1, #0
    movs	r1, #1
    movs	r2, #0
    bl	QueueActionParams
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    ldrb	r0, [r4, #0]
    b	.L_return
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
