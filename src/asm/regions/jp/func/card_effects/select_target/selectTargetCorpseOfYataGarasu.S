.file "selectTargetCorpseOfYataGarasu.S"
.thumb
.balign 4
SelectTargetCorpseOfYataGarasu:
    push	{r4, r5, r6, r7, lr}
    add	r4, r0, #0
    ldr	r0, .L_data_1
    movs	r1, #248
    lsl	r1, r1, #3
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #24
    cmp	r0, #0
    beq	.L_loc_2
    cmp	r0, #1
    beq	.L_loc_7
    movs	r0, #0
    b	.L_loc_9
    .hword 0x0000   @ pad
.L_data_1:
    .word EffectContext
.L_loc_2:
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r4, #8]
    and	r0, r2
    strb	r0, [r4, #8]
    movs	r7, #0
    movs	r5, #0
    ldr	r6, .L_data_2
.L_loc_3:
    ldrb	r3, [r4, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r1, r1, r0
    movs	r0, #11
    mul	r0, r1
    add	r0, r5, r0
    ldr	r2, .L_data_3
    add	r1, r6, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    cmp	r2, #255
    beq	.L_loc_4
    movs	r1, #127
    and	r1, r2
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_loc_4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, .L_data_4
    mul	r1, r2
    add	r0, r0, r1
    add	r2, r0, r6
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_loc_4
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #17
    bl	IsSpiritMonster
    cmp	r0, #0
    beq	.L_loc_4
    movs	r7, #1
.L_loc_4:
    add	r5, #1
    cmp	r7, #0
    bne	.L_loc_5
    cmp	r5, #4
    ble	.L_loc_3
    add	r0, r4, #0
    movs	r1, #0
    b	.L_loc_8
.L_data_2:
    .word Duelist
.L_data_3:
    .word 0x00005610
.L_data_4:
    .word DUELIST_SIZE
.L_loc_5:
    movs	r0, #1
    ldrb	r3, [r4, #0]
    and	r0, r3
    cmp	r0, #0
    beq	.L_loc_6
    add	r0, r4, #0
    movs	r1, #1
    b	.L_loc_8
.L_loc_6:
    ldr	r0, .L_data_5
    ldr	r2, .L_data_6
    add	r1, r0, r2
    ldr	r3, .L_data_7
    add	r2, r0, r3
    movs	r3, #0
    bl	AskMultiple
    ldr	r2, .L_data_8
    movs	r0, #248
    lsl	r0, r0, #3
    add	r2, r2, r0
    ldr	r3, [r2, #0]
    lsl	r1, r3, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, .L_data_9
    and	r0, r3
    orr	r0, r1
    str	r0, [r2, #0]
    movs	r0, #0
    b	.L_loc_9
    .hword 0x0000
.L_data_5:
    .word str_select_effect_to_activate
.L_data_6:
    .word 0x00000DF2
.L_data_7:
    .word 0x00000E1C
.L_data_8:
    .word EffectContext
.L_data_9:
    .word 0xFFFC03FF
.L_loc_7:
    ldr	r0, .L_data_10
    ldr	r1, .L_data_11
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    add	r0, r4, #0
.L_loc_8:
    bl	F_08051650
    movs	r0, #1
.L_loc_9:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
.L_data_10:
    .word PromptState
.L_data_11:
    .word PromptState_answer
