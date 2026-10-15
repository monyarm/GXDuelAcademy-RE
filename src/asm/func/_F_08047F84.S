.file "_F_08047F84.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #4
    add	r7, r0, #0
    mov	r8, r1
    movs	r0, #8
    ldrb	r1, [r7, #2]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r2, r0, #24
    cmp	r2, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =EffectContext
    ldr	r1, =0x000007C6
    add	r0, r0, r1
    ldrb	r6, [r0, #0]
    cmp	r6, #127
    beq	.L_skip_3
    cmp	r6, #127
    bgt	.L_skip_4
    cmp	r6, #126
    bne	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    b	.L_skip_2
    .ltorg
.L_skip_4:
    cmp	r6, #128
    beq	.L_skip_7
    b	.L_skip_2
.L_skip_7:
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r5, =card_number_to_id
    ldr	r4, =PlayerDuelData
    ldrh	r1, [r7, #0]
    lsl	r3, r1, #23
    lsr	r2, r3, #24
    movs	r1, #127
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    and	r6, r3
    lsr	r3, r6, #7
    ldr	r1, =0x00002B08
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r4
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r5
    ldrh	r1, [r1, #0]
    movs	r2, #0
    bl	F_0805AEB0
    cmp	r0, #0
    bne	.L_skip_8
    add	r0, r7, #0
    mov	r1, r8
    bl	EffectActivationGatekeeper
    cmp	r0, #0
    beq	.L_skip_2
.L_skip_8:
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #1
    ldrb	r1, [r7, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_9
    ldr	r3, =PlayerDuelData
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
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    movs	r1, #0
    bl	F_08072ECC
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #126
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    ldr	r0, =str_select_monster_in_the_list_to_special_su_2
    bl	AskQuestion
    movs	r0, #127
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r5, =card_number_to_id
    ldr	r4, =PlayerDuelData
    ldrh	r7, [r7, #0]
    lsl	r3, r7, #23
    lsr	r1, r3, #24
    and	r1, r6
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
    ldrh	r2, [r1, #0]
    movs	r1, #18
    movs	r3, #0
    bl	FusionSummonDialogue
    movs	r0, #126
    b	.L_skip_10
    .ltorg
.L_skip_6:
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r4, =DuelState
    ldr	r1, [r4, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    str	r2, [sp, #0]
    movs	r2, #0
    movs	r3, #1
    bl	RecordMonsterSummon
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r7, [r7, #0]
    lsl	r1, r7, #23
    lsr	r1, r1, #24
    ldr	r2, [r4, #36]
    lsl	r2, r2, #13
    lsr	r2, r2, #24
    movs	r3, #4
    bl	F_0801A5BC
    movs	r0, #125
    b	.L_skip_10
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_skip_10:
    add	sp, #4
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #128
    mov	r8, r0
    ldr	r0, =EffectContext
    ldr	r1, =0x000007C6
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #127
    beq	.L_skip_11
    cmp	r0, #127
    bgt	.L_skip_12
    cmp	r0, #126
    bne	.L_skip_13
    b	.L_skip_14
.L_skip_13:
    b	.L_skip_15
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    cmp	r0, #128
    beq	.L_skip_16
    b	.L_skip_15
.L_skip_16:
    movs	r7, #0
    movs	r5, #0
    mov	r2, r8
    ldrb	r3, [r2, #0]
    ldr	r0, =PlayerDuelData
    mov	ip, r0
    mov	r9, r3
    ldr	r1, =0x00005610
    add	r1, ip
    mov	sl, r1
    movs	r6, #1
    and	r6, r3
.L_loop:
    mov	r2, r9
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    movs	r1, #11
    mul	r0, r1
    add	r0, r5, r0
    add	r0, sl
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_17
    movs	r1, #127
    and	r1, r4
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_17
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r4, #7
    ldr	r1, =0x00002B08
    mul	r1, r2
    add	r0, r0, r1
    add	r0, ip
    add	r1, r0, #0
    add	r1, #59
    ldrb	r0, [r1, #0]
    cmp	r0, #0
    beq	.L_skip_17
    ldrb	r1, [r1, #0]
    add	r7, r1, r7
    cmp	r6, #0
    beq	.L_skip_17
    b	.L_skip_18
.L_skip_17:
    add	r5, #1
    cmp	r5, #9
    ble	.L_loop
    cmp	r7, #0
    ble	.L_skip_19
    ldr	r1, =str_select_card_in_the_list_and_remove_6_d_7
    mov	r0, sp
    movs	r2, #1
    bl	F_080E1FF0
    mov	r0, sp
    bl	AskQuestion
    movs	r0, #127
    b	.L_skip_20
    .ltorg
.L_skip_19:
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    mov	r3, r8
    ldrh	r3, [r3, #0]
    lsl	r2, r3, #23
    lsr	r1, r2, #24
    add	r2, r1, #0
    bl	F_080184C0
    b	.L_skip_15
.L_skip_11:
    movs	r0, #6
    movs	r1, #0
    bl	ClearZoneEffects
    movs	r5, #0
    ldr	r4, =PlayerDuelData
.L_loop_2:
    mov	r1, r8
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #11
    mul	r0, r1
    add	r0, r5, r0
    ldr	r2, =0x00005610
    add	r1, r4, r2
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_21
    movs	r1, #127
    and	r1, r3
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_21
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r3, #7
    ldr	r1, =0x00002B08
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r4
    add	r0, #59
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_21
    add	r0, r3, #0
    bl	RemoveCardFromEffectRegister
.L_skip_21:
    add	r5, #1
    cmp	r5, #9
    ble	.L_loop_2
    ldr	r4, =DuelState + 0x24
    movs	r0, #0
    movs	r1, #1
    add	r2, r4, #0
    movs	r3, #9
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
    movs	r0, #126
    b	.L_skip_20
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_14:
    movs	r5, #0
    ldr	r0, =CardListParams
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #21
    lsr	r0, r0, #22
    cmp	r5, r0
    bge	.L_skip_15
    ldr	r4, =DuelState
.L_loop_3:
    ldr	r1, [r4, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    movs	r0, #69
    movs	r2, #1
    bl	DrawDialogueNumber
    add	r4, #4
    add	r5, #1
    ldr	r0, =CardListParams
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #21
    lsr	r0, r0, #22
    cmp	r5, r0
    blt	.L_loop_3
    b	.L_skip_15
    .ltorg
.L_skip_18:
    ldr	r0, =0x00008001
    add	r1, r4, #0
    bl	F_08022084
    ldr	r0, =0x00008045
    add	r1, r4, #0
    movs	r2, #1
    bl	DrawDialogueNumber
.L_skip_15:
    movs	r0, #0
.L_skip_20:
    add	sp, #128
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
