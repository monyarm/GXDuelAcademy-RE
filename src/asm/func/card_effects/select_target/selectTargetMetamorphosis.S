.file "selectTargetMetamorphosis.S"
.thumb
SelectTargetMetamorphosis:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r6, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r0, r0, r1
    mov	r8, r0
    ldr	r0, [r0, #0]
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
    bne	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    cmp	r0, #3
    bne	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    b	.L_skip_4
.L_skip_3:
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r6, #8]
    and	r0, r2
    strb	r0, [r6, #8]
    ldr	r0, =str_select_monster_to_offer_as_a_tribute
    bl	AskQuestion
    mov	r3, r8
    ldr	r2, [r3, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
.L_loop:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #240
    bl	F_08009094
    cmp	r0, #0
    beq	.L_loop
    ldr	r4, =PlayerDuelData
    mov	r9, r4
    ldr	r0, =0x00005668
    add	r0, r9
    ldrb	r7, [r0, #0]
    movs	r0, #127
    mov	sl, r0
    add	r1, r7, #0
    and	r1, r0
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r7, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r9
    add	r0, #49
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r4, r0, #28
    ldrb	r3, [r6, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldr	r1, =card_number_to_id
    mov	ip, r1
    ldrh	r2, [r6, #0]
    lsl	r3, r2, #23
    lsr	r1, r3, #24
    mov	r2, sl
    and	r2, r1
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #4
    movs	r5, #128
    lsr	r2, r3, #31
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r2, r3
    add	r1, r1, r2
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r1, r1, #17
    lsr	r1, r1, #16
    add	r1, ip
    ldrh	r1, [r1, #0]
    add	r2, r4, #0
    bl	F_0805AEB0
    cmp	r0, #0
    ble	.L_skip_9
    ldr	r0, =EffectContext
    ldr	r1, =0x000007C2
    add	r2, r0, r1
    lsl	r1, r4, #2
    ldr	r0, =0xFFFFFC03
    ldrh	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    ldrb	r4, [r6, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    ldrh	r6, [r6, #0]
    lsl	r3, r6, #23
    lsr	r2, r3, #24
    mov	r1, sl
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    and	r5, r3
    lsr	r1, r5, #7
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r9
    ldrh	r2, [r2, #36]
    lsl	r2, r2, #17
    lsr	r2, r2, #17
    add	r1, r7, #0
    bl	F_080184EC
    mov	r4, r8
    ldr	r2, [r4, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r4, #0]
.L_skip_9:
    movs	r0, #3
    bl	F_080E6D88
    b	.L_loop
    .ltorg
.L_skip_6:
    ldr	r0, [pc, #4]
    bl	AskQuestion
    b	.L_skip_10
    strh	r6, [r7, #6]
    lsr	r6, r0, #5
.L_skip_8:
    ldrb	r2, [r6, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldr	r5, =card_number_to_id
    ldr	r7, =PlayerDuelData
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
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r7
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r5
    ldrh	r2, [r1, #0]
    ldr	r3, =EffectContext
    ldr	r4, =0x000007C2
    add	r1, r3, r4
    ldrh	r1, [r1, #0]
    lsl	r3, r1, #22
    lsr	r3, r3, #24
    movs	r1, #18
    bl	FusionSummonDialogue
.L_skip_10:
    mov	r0, r8
    ldr	r2, [r0, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r2
    orr	r0, r1
    mov	r1, r8
    str	r0, [r1, #0]
    b	.L_loop
    .ltorg
.L_skip_4:
    ldr	r2, [pc, #44]
    ldr	r1, [r2, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    add	r0, r6, #0
    bl	F_08051650
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    ldr	r3, =DuelState
    ldr	r1, [r3, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    bl	F_0801AB04
    movs	r0, #1
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
