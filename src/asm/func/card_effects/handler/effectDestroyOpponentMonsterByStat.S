.file "effectDestroyOpponentMonsterByStat.S"
.thumb
EffectDestroyOpponentMonsterByStat:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #268
    mov	r8, r0
    movs	r0, #8
    mov	r1, r8
    ldrb	r1, [r1, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r2, =EffectContext
    mov	sl, r2
    ldr	r0, =0x000007C6
    add	r0, sl
    ldrb	r5, [r0, #0]
    cmp	r5, #120
    bne	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    cmp	r5, #128
    beq	.L_skip_5
    b	.L_skip_2
.L_skip_5:
    movs	r3, #1
    neg	r3, r3
    str	r3, [sp, #260]
    movs	r0, #0
    str	r0, [sp, #264]
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    mov	r1, r8
    ldrh	r1, [r1, #0]
    lsl	r2, r1, #23
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    and	r5, r2
    lsr	r2, r5, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r2, [r0, #0]
    ldr	r0, =CARD_FISSURE
    cmp	r2, r0
    beq	.L_skip_6
    ldr	r0, =CARD_SMASHING_GROUND
    cmp	r2, r0
    beq	.L_skip_7
    b	.L_skip_8
    .ltorg
.L_skip_6:
    ldr	r2, =0x0001869F
    str	r2, [sp, #256]
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    movs	r3, #0
    str	r3, [sp, #256]
.L_skip_8:
    movs	r0, #0
    mov	sl, r0
    ldr	r1, =PlayerDuelData
    mov	r9, r1
.L_loop:
    mov	r2, r8
    ldrb	r2, [r2, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r1, r1, r0
    movs	r0, #11
    mul	r0, r1
    add	r0, sl
    ldr	r1, =TargetSelect - PlayerDuelData
    add	r1, r9
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    bne	.L_skip_9
    b	.L_skip_10
.L_skip_9:
    mov	r0, r8
    add	r1, r4, #0
    bl	CanTargetOpponentFaceUp
    cmp	r0, #0
    bne	.L_skip_11
    b	.L_skip_10
.L_skip_11:
    mov	r0, r8
    ldrh	r3, [r0, #0]
    lsl	r2, r3, #23
    lsr	r1, r2, #24
    movs	r5, #127
    add	r0, r5, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r6, #128
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =card_number_to_id
    mov	ip, r0
    ldr	r0, =CARD_FISSURE
    cmp	r1, r0
    beq	.L_skip_12
    ldr	r0, =CARD_SMASHING_GROUND
    cmp	r1, r0
    beq	.L_skip_13
    b	.L_skip_14
    .ltorg
.L_skip_12:
    add	r0, r4, #0
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r4, #0
    and	r0, r6
    asr	r0, r0, #7
    mul	r0, r2
    add	r1, r1, r0
    mov	r0, r9
    add	r0, #40
    add	r1, r1, r0
    b	.L_skip_15
.L_skip_13:
    add	r0, r4, #0
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r4, #0
    and	r0, r6
    asr	r0, r0, #7
    mul	r0, r2
    add	r1, r1, r0
    ldr	r2, =UnkRam_0202227C
    add	r1, r1, r2
.L_skip_15:
    ldr	r7, [r1, #0]
.L_skip_14:
    ldr	r0, [sp, #256]
    cmp	r7, r0
    bne	.L_skip_16
    ldr	r1, [sp, #264]
    add	r1, #1
    str	r1, [sp, #264]
.L_skip_16:
    lsl	r3, r3, #23
    lsr	r1, r3, #24
    movs	r0, #127
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    add	r3, r1, #0
    movs	r0, #128
    and	r0, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r9
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, ip
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_FISSURE
    cmp	r1, r0
    beq	.L_skip_17
    ldr	r0, =CARD_SMASHING_GROUND
    cmp	r1, r0
    beq	.L_skip_18
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_17:
    ldr	r2, [sp, #256]
    cmp	r7, r2
    bge	.L_skip_10
    str	r7, [sp, #256]
    str	r4, [sp, #260]
    movs	r3, #1
    str	r3, [sp, #264]
    b	.L_skip_10
.L_skip_18:
    ldr	r0, [sp, #256]
    cmp	r7, r0
    ble	.L_skip_10
    str	r7, [sp, #256]
    str	r4, [sp, #260]
    movs	r1, #1
    str	r1, [sp, #264]
.L_skip_10:
    movs	r2, #1
    add	sl, r2
    mov	r3, sl
    cmp	r3, #4
    bgt	.L_skip_19
    b	.L_loop
.L_skip_19:
    ldr	r0, [sp, #264]
    cmp	r0, #0
    bne	.L_skip_20
    b	.L_skip_2
.L_skip_20:
    cmp	r0, #1
    beq	.L_skip_21
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    mov	r1, r8
    ldrh	r1, [r1, #0]
    lsl	r2, r1, #23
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
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_FISSURE
    cmp	r1, r0
    beq	.L_skip_22
    ldr	r0, =CARD_SMASHING_GROUND
    cmp	r1, r0
    beq	.L_skip_23
    b	.L_skip_24
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_21:
    mov	r2, r8
    ldrb	r2, [r2, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    mov	r3, r8
    ldrh	r3, [r3, #0]
    lsl	r2, r3, #23
    lsr	r2, r2, #24
    ldr	r1, [sp, #260]
    bl	F_080184C0
    b	.L_skip_2
.L_skip_22:
    ldr	r1, =str_there_are_several_face_up_monsters_with
    mov	r0, sp
    ldr	r2, [sp, #256]
    bl	F_080E1FF0
    b	.L_skip_24
    .ltorg
.L_skip_23:
    ldr	r1, =str_there_are_several_face_up_monsters_with_2
    mov	r0, sp
    ldr	r2, [sp, #256]
    bl	F_080E1FF0
.L_skip_24:
    mov	r0, sp
    bl	AskQuestion
    ldr	r0, =EffectContext
    movs	r1, #146
    lsl	r1, r1, #4
    add	r0, r0, r1
    add	r2, sp, #256
    ldrh	r2, [r2, #0]
    strh	r2, [r0, #0]
.L_loop_2:
    movs	r0, #120
    b	.L_skip_25
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    mov	r3, r8
    ldrb	r3, [r3, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #240
    lsl	r0, r1
    bl	F_08009094
    cmp	r0, #0
    beq	.L_loop_2
    ldr	r0, =PlayerDuelData
    mov	r9, r0
    ldr	r0, =0x00005668
    add	r0, r9
    ldrb	r5, [r0, #0]
    mov	r0, r8
    add	r1, r5, #0
    bl	CanTargetOpponentFaceUp
    cmp	r0, #0
    beq	.L_skip_26
    movs	r1, #0
    mov	ip, r1
    ldr	r4, =card_number_to_id
    mov	r2, r8
    ldrh	r3, [r2, #0]
    lsl	r2, r3, #23
    lsr	r1, r2, #24
    movs	r6, #127
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r7, #128
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_FISSURE
    cmp	r1, r0
    beq	.L_skip_27
    ldr	r0, =CARD_SMASHING_GROUND
    cmp	r1, r0
    beq	.L_skip_28
    b	.L_skip_29
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_27:
    add	r0, r5, #0
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r5, #0
    and	r0, r7
    asr	r0, r0, #7
    mul	r0, r2
    add	r1, r1, r0
    mov	r0, r9
    add	r0, #40
    add	r1, r1, r0
    movs	r2, #146
    lsl	r2, r2, #4
    add	r2, sl
    ldr	r0, [r1, #0]
    ldrh	r2, [r2, #0]
    cmp	r0, r2
    bne	.L_skip_29
    b	.L_skip_30
.L_skip_28:
    add	r0, r5, #0
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r5, #0
    and	r0, r7
    asr	r0, r0, #7
    mul	r0, r2
    add	r1, r1, r0
    mov	r0, r9
    add	r0, #44
    add	r1, r1, r0
    movs	r2, #146
    lsl	r2, r2, #4
    add	r2, sl
    ldr	r0, [r1, #0]
    ldrh	r2, [r2, #0]
    cmp	r0, r2
    bne	.L_skip_29
    movs	r0, #1
    mov	ip, r0
.L_skip_29:
    mov	r1, ip
    cmp	r1, #0
    beq	.L_skip_26
.L_skip_30:
    mov	r2, r8
    ldrb	r2, [r2, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    lsl	r2, r3, #23
    lsr	r2, r2, #24
    add	r1, r5, #0
    bl	F_080184C0
    b	.L_skip_2
.L_skip_26:
    movs	r0, #3
    bl	F_080E6D88
    b	.L_loop_2
.L_skip_2:
    movs	r0, #0
.L_skip_25:
    add	sp, #268
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
