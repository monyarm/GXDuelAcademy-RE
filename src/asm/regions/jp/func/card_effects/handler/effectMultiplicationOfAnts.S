.file "effectMultiplicationOfAnts.S"
.thumb
.balign 4
EffectMultiplicationOfAnts:
    push	{r4, lr}
    add	r2, r0, #0
    movs	r0, #8
    ldrb	r1, [r2, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_6
    ldr	r0, .L_data_1
    ldr	r1, .L_data_2
    add	r3, r0, r1
    ldrb	r1, [r3, #0]
    add	r4, r0, #0
    cmp	r1, #127
    beq	.L_loc_3
    cmp	r1, #127
    bgt	.L_loc_2
    cmp	r1, #126
    beq	.L_loc_4
    b	.L_loc_6
    .hword 0x0000
.L_data_1:
    .word EffectContext
.L_data_2:
    .word EffectContext_handler_step
.L_loc_2:
    cmp	r1, #128
    bne	.L_loc_6
    ldr	r1, .L_data_3
    add	r0, r0, r1
    movs	r1, #2
    strb	r1, [r0, #0]
    ldrb	r0, [r3, #0]
    sub	r0, #1
    strb	r0, [r3, #0]
.L_loc_3:
    ldr	r0, .L_data_3
    add	r4, r4, r0
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    beq	.L_loc_6
    ldrb	r2, [r2, #0]
    lsl	r1, r2, #31
    lsr	r0, r1, #31
    add	r1, r0, #0
    movs	r2, #4
    bl	F_0806CB30
    cmp	r0, #0
    bne	.L_loc_5
    b	.L_loc_6
.L_data_3:
    .word EffectContext_unk_7C7
.L_loc_4:
    ldr	r1, .L_data_4
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_loc_6
    movs	r0, #127
    b	.L_loc_7
    .hword 0x0000   @ pad
.L_data_4:
    .word EffectContext_unk_7C7
.L_loc_5:
    ldrb	r0, [r4, #0]
    sub	r0, #1
    strb	r0, [r4, #0]
    movs	r0, #126
    b	.L_loc_7
.L_loc_6:
    movs	r0, #0
.L_loc_7:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000
