.file "selectTargetKeldo.S"
.thumb
SelectTargetKeldo:
@ name: low confidence, shared by #6135; Keldo
    push	{r4, r5, r6, r7, lr}
    sub	sp, #256
    add	r6, r0, #0
    ldr	r0, =EffectContext
    movs	r2, #248
    lsl	r2, r2, #3
    add	r7, r0, r2
    ldr	r0, [r7, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    beq	.L_skip_2
    movs	r4, #0
    b	.L_skip_3
    .ltorg
.L_skip:
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r6, #8]
    and	r0, r2
    strb	r0, [r6, #8]
    add	r0, r6, #0
    bl	ConditionGraveyardHasTwoMonsters
    cmp	r0, #0
    bne	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    ldrb	r1, [r6, #0]
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_6
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r5, =card_number_to_id
    ldr	r4, =Duelist
    ldrh	r1, [r6, #0]
    lsl	r3, r1, #23
    lsr	r2, r3, #24
    movs	r1, #127
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    movs	r1, #128
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r3, =DUELIST_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r4
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r5
    ldrh	r1, [r1, #0]
    movs	r2, #0
    bl	CountEffectCandidates
    movs	r4, #0
.L_loop:
    add	r0, r4, #0
    bl	GetCardListLocation
    add	r1, r0, #0
    add	r0, r6, #0
    bl	AddEffectTarget
    add	r4, #1
    cmp	r4, #1
    ble	.L_loop
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r1, =str_select_6_d_7_cards_in_the_list
    mov	r0, sp
    movs	r2, #2
    bl	ReplaceNumberInTemplate
    mov	r0, sp
    bl	AskQuestion
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldrb	r2, [r6, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldr	r5, =card_number_to_id
    ldr	r4, =Duelist
    ldrh	r6, [r6, #0]
    lsl	r3, r6, #23
    lsr	r2, r3, #24
    movs	r1, #127
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    movs	r1, #128
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r3, =DUELIST_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r4
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r5
    ldrh	r1, [r1, #0]
    movs	r2, #0
    bl	CountEffectCandidates
    ldr	r4, =DuelState + 0x24
    movs	r0, #0
    movs	r1, #2
    add	r2, r4, #0
    movs	r3, #1
    bl	InitEffectDialogue
    add	r2, r4, #0
    sub	r2, #36
    movs	r0, #63
    ldrb	r1, [r2, #31]
    and	r0, r1
    strb	r0, [r2, #31]
    sub	r4, #4
    movs	r0, #4
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #0]
.L_skip_7:
    ldr	r2, [r7, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r7, #0]
    movs	r0, #0
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, [pc, #32]
    lsl	r1, r4, #2
    add	r1, r1, r0
    ldr	r1, [r1, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    add	r0, r6, #0
    bl	AddEffectTarget
    add	r4, #1
    cmp	r4, #1
    ble	.L_skip_3
.L_skip_5:
    movs	r0, #1
.L_skip_8:
    add	sp, #256
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    ldr	r7, [sp, #0]
    lsl	r1, r0, #8
