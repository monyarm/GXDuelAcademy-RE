.file "renderDuelFieldBackground.S"
.thumb
RenderDuelFieldBackground:
    push	{r4, lr}
    sub	sp, #8
    ldr	r1, =CardListParams
    ldrh	r2, [r1, #8]
    lsl	r0, r2, #20
    lsr	r0, r0, #20
    add	r2, r1, #0
    cmp	r0, #9
    bhi	.L_case_2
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
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_6
.L_case:
    ldr	r0, [r2, #8]
    lsl	r0, r0, #15
    lsr	r0, r0, #27
    movs	r1, #15
    and	r1, r0
    cmp	r1, #3
    beq	.L_skip
    cmp	r1, #3
    bgt	.L_skip_2
    cmp	r1, #1
    beq	.L_skip_3
    b	.L_case_2
.L_skip_2:
    cmp	r1, #4
    beq	.L_skip_4
    b	.L_case_2
.L_skip:
    ldr	r0, =card_pile_backgrounds
    ldr	r2, [r0, #8]
    b	.L_skip_5
    .ltorg
.L_skip_4:
    ldr	r0, =card_pile_backgrounds
    ldr	r2, [r0, #20]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, =card_pile_backgrounds
    ldr	r2, [r0, #4]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    ldr	r0, =card_pile_backgrounds
    ldr	r2, [r0, #16]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    ldr	r0, =card_pile_backgrounds
    ldr	r2, [r0, #12]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    ldr	r0, =card_pile_backgrounds
    ldr	r2, [r0, #24]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_6:
    ldr	r0, =card_pile_backgrounds
    ldr	r2, [r0, #28]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldr	r0, =card_pile_backgrounds
    ldr	r2, [r0, #0]
.L_skip_5:
    ldr	r4, =CardListScreen
    movs	r0, #0
    str	r0, [sp, #0]
    str	r2, [sp, #4]
    add	r0, r4, #0
    movs	r1, #3
    movs	r2, #0
    movs	r3, #1
    bl	CardPileBackgroundLoad
    movs	r1, #136
    lsl	r1, r1, #4
    add	r0, r4, r1
    movs	r1, #128
    bl	FastClearMemory
    ldr	r2, =scene_card_list_filters_types
    ldr	r1, =CardListParams
    movs	r0, #128
    lsl	r0, r0, #5
    ldrh	r1, [r1, #8]
    cmp	r1, r0
    bne	.L_skip_6
    ldr	r2, =scene_card_list_filters
.L_skip_6:
    ldr	r0, =CardListScreen_unk_180C_0
    add	r1, r4, r0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_7
    movs	r1, #128
    lsl	r1, r1, #4
    add	r0, r4, r1
    movs	r1, #78
    str	r1, [sp, #0]
    str	r2, [sp, #4]
    movs	r1, #2
    movs	r2, #64
    movs	r3, #5
    bl	CardPileBackgroundLoad
.L_skip_7:
    ldr	r0, =SysState
    movs	r2, #242
    lsl	r2, r2, #1
    add	r1, r0, r2
    ldr	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_skip_8
    ldr	r0, =F_080AD820+1
    str	r0, [r1, #0]
.L_skip_8:
    add	sp, #8
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
