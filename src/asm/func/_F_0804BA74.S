.file "_F_0804BA74.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #256
    add	r6, r0, #0
    mov	r9, r1
    movs	r0, #30
    ldrb	r1, [r6, #1]
    and	r0, r1
    cmp	r0, #12
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldrh	r4, [r6, #0]
    lsl	r2, r4, #23
    lsr	r2, r2, #24
    ldr	r3, =PlayerDuelData
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =0x00002B08
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r3
    add	r0, #58
    ldrb	r0, [r0, #0]
    mov	r8, r0
    ldr	r0, =0x000017AE
    mov	r2, r8
    sub	r7, r0, r2
    ldr	r0, =EffectContext
    ldr	r1, =0x000007C6
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    sub	r0, #118
    add	r2, r4, #0
    mov	sl, r3
    cmp	r0, #10
    bls	.L_skip_3
    b	.L_case_4
.L_skip_3:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
.L_case_7:
    lsl	r2, r2, #23
    lsr	r1, r2, #24
    movs	r5, #127
    add	r0, r5, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, sl
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r5, #0
    and	r0, r1
    cmp	r0, #5
    beq	.L_skip_4
    b	.L_case_4
.L_skip_4:
    movs	r0, #8
    ldrb	r3, [r6, #2]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_5
    b	.L_case_4
.L_skip_5:
    ldrb	r0, [r6, #0]
    lsl	r4, r0, #31
    lsr	r4, r4, #31
    lsl	r0, r7, #16
    lsr	r0, r0, #16
    mov	r9, r0
    bl	F_080DD72C
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r0, r4, #0
    bl	F_0801112C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_6
    b	.L_case_4
.L_skip_6:
    mov	r1, r8
    cmp	r1, #1
    ble	.L_skip_7
    b	.L_case_4
.L_skip_7:
    ldrb	r2, [r6, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldr	r4, =card_number_to_id
    ldrh	r1, [r6, #0]
    lsl	r3, r1, #23
    lsr	r2, r3, #24
    add	r1, r5, #0
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    movs	r1, #128
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r3, =0x00002B08
    mul	r1, r3
    add	r2, r2, r1
    add	r2, sl
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r4
    ldrh	r1, [r1, #0]
    add	r2, r7, #0
    bl	F_0805AEB0
    cmp	r0, #0
    bne	.L_skip_8
    b	.L_case_4
.L_skip_8:
    movs	r0, #1
    ldrb	r6, [r6, #0]
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip_9
    movs	r0, #126
    b	.L_skip_10
    .ltorg
.L_skip_9:
    ldr	r4, =str_select_5_s_7_in_the_list_to_place_on_the
    mov	r0, r9
    bl	F_080DD72C
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    mov	r0, sp
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskQuestion
    movs	r0, #127
    b	.L_skip_10
    .ltorg
.L_case_6:
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    ldr	r4, =card_number_to_id
    lsl	r3, r2, #23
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
    ldr	r3, =0x00002B08
    mul	r1, r3
    add	r2, r2, r1
    add	r2, sl
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r4
    ldrh	r2, [r1, #0]
    movs	r1, #18
    add	r3, r7, #0
    bl	FusionSummonDialogue
    movs	r0, #126
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    ldr	r5, =DuelState
    ldr	r4, [r5, #36]
    lsl	r4, r4, #13
    lsr	r4, r4, #24
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    bl	F_08011120
    ldrb	r2, [r6, #0]
    lsl	r1, r2, #31
    movs	r7, #1
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r2, #63
    and	r2, r0
    lsl	r2, r2, #4
    movs	r0, #160
    lsl	r0, r0, #5
    orr	r2, r0
    orr	r1, r2
    movs	r0, #8
    orr	r1, r0
    add	r0, r4, #0
    bl	F_080188AC
    ldr	r4, =PlayerDuelData
    ldr	r2, [r5, #36]
    lsl	r2, r2, #13
    lsr	r2, r2, #24
    movs	r3, #127
    add	r1, r2, #0
    and	r1, r3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =0x00002B08
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r4
    ldr	r0, [r0, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #12
    bne	.L_skip_11
    ldrb	r3, [r6, #0]
    and	r7, r3
    movs	r0, #36
    cmp	r7, #0
    beq	.L_skip_12
    ldr	r0, =0x00008024
.L_skip_12:
    bl	F_080220D4
.L_skip_11:
    movs	r0, #1
    ldrb	r1, [r6, #0]
    and	r0, r1
    movs	r2, #64
    cmp	r0, #0
    beq	.L_skip_13
    ldr	r2, =0x00008040
.L_skip_13:
    ldrh	r3, [r6, #0]
    lsl	r1, r3, #23
    lsr	r1, r1, #24
    add	r0, r2, #0
    bl	F_08022084
    mov	r0, r8
    cmp	r0, #1
    bne	.L_skip_14
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r5, =card_number_to_id
    ldr	r4, =PlayerDuelData
    ldrh	r2, [r6, #0]
    lsl	r3, r2, #23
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
    ldr	r3, =0x00002B08
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r4
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r5
    ldrh	r1, [r1, #0]
    ldr	r2, =0x00001788
    bl	F_0805AEB0
    cmp	r0, #0
    bne	.L_skip_15
    ldrb	r3, [r6, #0]
    lsl	r0, r3, #31
    b	.L_skip_16
    .ltorg
.L_skip_15:
    add	r0, r6, #0
    mov	r1, r9
    bl	EffectActivationGatekeeper
    cmp	r0, #0
    beq	.L_skip_17
    ldrb	r2, [r6, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    bne	.L_skip_18
    ldrb	r3, [r6, #0]
    lsl	r0, r3, #31
    b	.L_skip_16
.L_skip_18:
    add	r0, r6, #0
    mov	r1, r9
    bl	F_08030304
    cmp	r0, #0
    bne	.L_skip_19
.L_skip_17:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
.L_skip_16:
    lsr	r0, r0, #31
    ldrh	r6, [r6, #0]
    lsl	r2, r6, #23
    lsr	r1, r2, #24
    add	r2, r1, #0
    bl	F_08018518
.L_skip_14:
    movs	r0, #10
    b	.L_skip_10
.L_skip_19:
    movs	r0, #120
    b	.L_skip_10
.L_case_3:
    ldrb	r3, [r6, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldr	r4, =card_number_to_id
    lsl	r3, r2, #23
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
    ldr	r3, =0x00002B08
    mul	r1, r3
    add	r2, r2, r1
    add	r2, sl
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r4
    ldrh	r1, [r1, #0]
    ldr	r2, =0x00001788
    bl	F_0805AEB0
    movs	r0, #1
    ldrb	r6, [r6, #0]
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip_20
    movs	r0, #118
    b	.L_skip_10
    .ltorg
.L_skip_20:
    ldr	r0, =str_select_monster_in_the_list_to_special_su_3
    bl	AskQuestion
    movs	r0, #119
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    ldr	r4, =card_number_to_id
    lsl	r3, r2, #23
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
    ldr	r3, =0x00002B08
    mul	r1, r3
    add	r2, r2, r1
    add	r2, sl
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r4
    ldrh	r2, [r1, #0]
    ldr	r3, =0x00001788
    movs	r1, #18
    bl	FusionSummonDialogue
    movs	r0, #118
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    lsl	r2, r2, #23
    lsr	r1, r2, #24
    add	r2, r1, #0
    bl	F_08018518
    ldrb	r2, [r6, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldr	r4, =DuelState
    ldr	r1, [r4, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    movs	r2, #1
    movs	r3, #5
    bl	RecordMonsterSet
    ldr	r5, =PlayerDuelData
    ldr	r2, [r4, #36]
    lsl	r2, r2, #13
    lsr	r2, r2, #24
    movs	r3, #127
    add	r1, r2, #0
    and	r1, r3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =0x00002B08
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r5
    ldr	r0, [r0, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #12
    beq	.L_skip_21
    b	.L_skip_14
.L_skip_21:
    movs	r0, #1
    ldrb	r6, [r6, #0]
    and	r0, r6
    movs	r1, #36
    cmp	r0, #0
    beq	.L_skip_22
    ldr	r1, =0x00008024
.L_skip_22:
    add	r0, r1, #0
    bl	F_080220D4
    b	.L_skip_14
    .ltorg
.L_skip_2:
    ldrh	r6, [r6, #0]
    lsl	r1, r6, #23
    lsr	r1, r1, #24
    movs	r0, #66
    bl	F_08022084
.L_case_4:
    movs	r0, #0
.L_skip_10:
    add	sp, #256
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    add	r6, r0, #0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_23
    movs	r5, #0
    ldr	r7, =PlayerDuelData
.L_loop:
    ldrb	r2, [r6, #0]
    lsl	r4, r2, #31
    lsr	r1, r4, #31
    movs	r0, #11
    mul	r0, r1
    add	r0, r5, r0
    ldr	r2, =0x00005610
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_24
    movs	r1, #127
    and	r1, r3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r3, #7
    ldr	r1, =0x00002B08
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r7
    add	r0, #51
    ldrb	r1, [r0, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_25
    lsl	r0, r1, #26
    cmp	r0, #0
    blt	.L_skip_24
    lsr	r0, r4, #31
    add	r1, r3, #0
    movs	r2, #0
    movs	r3, #0
    bl	F_0801A36C
    b	.L_skip_24
    .ltorg
.L_skip_25:
    lsl	r0, r1, #26
    cmp	r0, #0
    bge	.L_skip_26
    lsr	r0, r4, #31
    add	r1, r3, #0
    movs	r2, #1
    bl	F_0801A2BC
    b	.L_skip_24
.L_skip_26:
    lsr	r0, r4, #31
    add	r1, r3, #0
    movs	r2, #1
    movs	r3, #1
    bl	F_0801A36C
.L_skip_24:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop
.L_skip_23:
    movs	r0, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
