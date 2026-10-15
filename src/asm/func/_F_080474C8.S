.file "_F_080474C8.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    add	r6, r0, #0
    add	r2, r1, #0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_case_2
.L_skip:
    ldr	r0, [r6, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #26
    cmp	r0, #0
    beq	.L_skip_2
    cmp	r0, #17
    bne	.L_skip_3
    add	r0, r6, #0
    add	r1, r2, #0
    bl	F_08045CA8
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_skip_4
.L_skip_3:
    movs	r0, #1
    b	.L_skip_4
.L_skip_2:
    ldr	r0, =EffectContext
    ldr	r3, =0x000007C6
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    sub	r0, #120
    cmp	r0, #8
    bls	.L_skip_5
    b	.L_case_2
.L_skip_5:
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
    .word .L_case_2
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
.L_case_7:
    add	r0, r6, #0
    add	r1, r2, #0
    bl	F_080354A4
    cmp	r0, #0
    bne	.L_skip_6
    b	.L_case_2
.L_skip_6:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r6, [r6, #0]
    lsl	r4, r6, #23
    lsr	r1, r4, #24
    ldr	r5, =PlayerDuelData
    add	r3, r1, #0
    movs	r2, #127
    and	r2, r3
    lsl	r3, r2, #2
    add	r3, r3, r2
    lsl	r3, r3, #4
    add	r4, r1, #0
    movs	r2, #128
    and	r2, r4
    lsl	r2, r2, #16
    lsr	r2, r2, #23
    ldr	r4, =0x00002B08
    mul	r2, r4
    add	r3, r3, r2
    add	r3, r3, r5
    ldrh	r3, [r3, #36]
    lsl	r2, r3, #17
    lsr	r2, r2, #17
    bl	F_080184EC
    movs	r0, #127
    b	.L_skip_4
    .ltorg
.L_case_6:
    ldr	r0, =str_select_monster_in_the_list_to_special_su_3
    bl	AskQuestion
    movs	r0, #126
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    movs	r2, #175
    lsl	r2, r2, #5
    movs	r1, #18
    movs	r3, #0
    bl	FusionSummonDialogue
    movs	r0, #125
    b	.L_skip_4
.L_case_4:
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    ldr	r4, =DuelState
    ldr	r1, [r4, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    movs	r2, #1
    movs	r3, #0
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
    bne	.L_skip_7
    movs	r0, #120
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    movs	r5, #0
.L_loop_2:
    ldr	r1, =PlayerDuelData
    ldr	r2, =0x00002B08
    add	r0, r5, #0
    mul	r0, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #27]
    lsl	r0, r0, #25
    movs	r4, #0
    add	r3, r5, #1
    mov	r8, r3
    cmp	r0, #0
    beq	.L_skip_8
    ldr	r0, =card_number_to_id
    mov	sl, r0
    movs	r7, #0
    movs	r3, #1
    mov	r9, r3
    add	r0, r5, #0
    and	r0, r3
    lsl	r3, r0, #7
.L_loop:
    add	r0, r5, #0
    mul	r0, r2
    add	r0, r7, r0
    add	r2, r0, r1
    ldr	r0, [r2, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    movs	r1, #127
    and	r1, r0
    cmp	r1, #0
    bne	.L_skip_9
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldrh	r0, [r0, #0]
    ldr	r1, =0x00000FA7
    cmp	r0, r1
    bne	.L_skip_9
    mov	r0, r9
    ldrb	r1, [r6, #0]
    and	r0, r1
    movs	r2, #59
    cmp	r0, #0
    beq	.L_skip_10
    ldr	r2, =0x0000803B
.L_skip_10:
    add	r1, r4, #0
    movs	r0, #127
    and	r1, r0
    orr	r1, r3
    add	r0, r2, #0
    movs	r2, #25
    str	r3, [sp, #0]
    bl	DrawDialogueNumber
    ldr	r3, [sp, #0]
.L_skip_9:
    add	r7, #80
    add	r4, #1
    ldr	r1, =PlayerDuelData
    ldr	r2, =0x00002B08
    add	r0, r5, #0
    mul	r0, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #27]
    lsl	r0, r0, #25
    lsr	r0, r0, #25
    cmp	r4, r0
    blt	.L_loop
.L_skip_8:
    mov	r5, r8
    cmp	r5, #1
    ble	.L_loop_2
    b	.L_case_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case:
    movs	r0, #1
    ldrb	r6, [r6, #0]
    and	r0, r6
    movs	r1, #36
    cmp	r0, #0
    beq	.L_skip_11
    ldr	r1, =0x00008024
.L_skip_11:
    add	r0, r1, #0
    bl	F_080220D4
.L_skip_7:
    movs	r0, #124
    b	.L_skip_4
    .ltorg
.L_case_2:
    movs	r0, #0
.L_skip_4:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{lr}
    add	r2, r0, #0
    movs	r0, #8
    ldrb	r1, [r2, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_12
    ldr	r0, =EffectContext
    ldr	r1, =0x000007C6
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #128
    bne	.L_skip_12
    ldrb	r1, [r2, #9]
    cmp	r1, #0
    beq	.L_skip_13
    cmp	r1, #1
    beq	.L_skip_14
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    ldrb	r2, [r2, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    movs	r1, #150
    lsl	r1, r1, #3
    bl	F_0801AD6C
    movs	r0, #10
    b	.L_return
.L_skip_14:
    ldrb	r2, [r2, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    sub	r0, r1, r0
    movs	r1, #200
    lsl	r1, r1, #2
    bl	F_0801ABF0
    movs	r0, #10
    b	.L_return
.L_skip_12:
    movs	r0, #0
.L_return:
    pop	{r1}
    bx	r1
