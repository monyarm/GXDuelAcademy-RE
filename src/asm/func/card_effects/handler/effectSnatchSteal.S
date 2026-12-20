.file "effectSnatchSteal.S"
.thumb
EffectSnatchSteal:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r5, r0, #0
    ldr	r0, =Duelist
    mov	r9, r0
    ldrh	r1, [r5, #0]
    lsl	r3, r1, #23
    lsr	r1, r3, #24
    movs	r6, #127
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    movs	r7, #128
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mov	r8, r2
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r9
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r6, #0
    and	r0, r1
    cmp	r0, #5
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, [r5, #0]
    ldr	r1, =0x0007FE00
    and	r0, r1
    movs	r1, #152
    lsl	r1, r1, #7
    cmp	r0, r1
    bne	.L_skip_3
    lsr	r1, r3, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r9
    add	r1, #60
    ldrb	r4, [r1, #0]
    lsr	r0, r3, #24
    movs	r1, #31
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_4
    b	.L_skip_2
.L_skip_4:
    cmp	r4, #255
    bne	.L_skip_5
    b	.L_skip_2
.L_skip_5:
    add	r0, r4, #0
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    and	r4, r7
    lsl	r0, r4, #16
    lsr	r0, r0, #23
    mov	r3, r8
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    mov	r0, r9
    add	r2, r1, r0
    ldr	r1, [r2, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r6, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_2
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_2
    ldrh	r5, [r5, #0]
    lsl	r2, r5, #23
    lsr	r1, r2, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r9
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r1, r7, #0
    and	r1, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    movs	r0, #1
    sub	r0, r0, r1
    movs	r1, #250
    lsl	r1, r1, #2
    bl	GainLifePoints
    b	.L_skip_2
    .ltorg
.L_skip_3:
    movs	r0, #15
    ldrb	r3, [r5, #8]
    and	r0, r3
    cmp	r0, #1
    bne	.L_skip_2
    ldrb	r4, [r5, #9]
    add	r0, r5, #0
    add	r1, r4, #0
    bl	CallCanTarget
    cmp	r0, #0
    bne	.L_skip_6
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r5, [r5, #0]
    lsl	r2, r5, #23
    lsr	r1, r2, #24
    add	r2, r1, #0
    bl	DestroyCard
    b	.L_skip_2
.L_skip_6:
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldrh	r3, [r5, #0]
    lsl	r1, r3, #23
    lsr	r1, r1, #24
    add	r2, r4, #0
    bl	F_0801A600
    ldr	r2, =card_number_to_id
    add	r0, r4, #0
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r4, #0
    and	r0, r7
    asr	r0, r0, #7
    mov	r3, r8
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r2
    ldr	r1, =CARD_GEARFRIED_THE_IRON_KNIGHT
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    beq	.L_skip_2
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_2
    ldrh	r5, [r5, #0]
    lsl	r0, r5, #23
    lsr	r0, r0, #24
    movs	r1, #31
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_2
    add	r0, r4, #0
    movs	r1, #0
    bl	F_0801A8A4
.L_skip_2:
    movs	r0, #0
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
