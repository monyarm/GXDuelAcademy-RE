.file "_F_080202DC.S"
.thumb
F_080202DC:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #8
    add	r5, r0, #0
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r2, #128
    add	r0, r5, #0
    and	r0, r2
    asr	r0, r0, #7
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r4
    add	r1, r1, r0
    add	r6, r1, r3
    ldr	r0, [r6, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r2, r0
    lsl	r2, r2, #16
    lsr	r2, r2, #23
    add	r0, r2, #0
    mul	r0, r4
    add	r0, r0, r3
    ldr	r1, =0x00002AEF
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    add	r7, r3, #0
    cmp	r0, #0
    bge	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r1, =card_number_to_id
    ldrh	r6, [r6, #36]
    lsl	r0, r6, #17
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_SPEAR_DRAGON
    cmp	r1, r0
    bne	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    cmp	r1, r0
    bgt	.L_skip_4
    ldr	r0, =CARD_AIRKNIGHT_PARSHATH
    cmp	r1, r0
    bne	.L_skip_5
    b	.L_skip_2
.L_skip_5:
    cmp	r1, r0
    bgt	.L_skip_6
    ldr	r0, =CARD_GAIA_THE_FIERCE_KNIGHT
    cmp	r1, r0
    bgt	.L_skip_7
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_7
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r0, =CARD_MAD_SWORD_BEAST
    cmp	r1, r0
    bne	.L_skip_9
    b	.L_skip_2
.L_skip_9:
    add	r0, #101
    cmp	r1, r0
    beq	.L_skip_8
    b	.L_skip_7
    .ltorg
.L_skip_4:
    ldr	r0, =CARD_MEFIST_THE_INFERNAL_GENERAL
    cmp	r1, r0
    bne	.L_skip_10
    b	.L_skip_2
.L_skip_10:
    cmp	r1, r0
    bgt	.L_skip_11
    ldr	r0, =CARD_GRAVEKEEPER_S_SPEAR_SOLDIER
    cmp	r1, r0
    bne	.L_skip_12
    b	.L_skip_2
.L_skip_12:
    add	r0, #201
    b	.L_skip_13
    .ltorg
.L_skip_11:
    ldr	r0, =CARD_ANCIENT_GEAR_GOLEM
    cmp	r1, r0
    bne	.L_skip_14
    b	.L_skip_2
.L_skip_14:
    cmp	r1, r0
    bgt	.L_skip_15
    ldr	r0, =0x000016FF
.L_skip_13:
    cmp	r1, r0
    bne	.L_skip_16
    b	.L_skip_2
.L_skip_16:
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    ldr	r0, =CARD_CYBER_END_DRAGON
    cmp	r1, r0
    bne	.L_skip_7
    b	.L_skip_2
    .ltorg
.L_skip_8:
    ldr	r0, =0x0000187D
    movs	r1, #127
    and	r1, r5
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    movs	r3, #128
    and	r5, r3
    asr	r4, r5, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r4
    add	r2, r2, r1
    add	r2, r2, r7
    ldr	r1, [r2, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    and	r3, r1
    lsl	r3, r3, #16
    lsr	r3, r3, #23
    movs	r4, #1
    add	r2, r4, #0
    lsl	r2, r3
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #131
    lsl	r1, r1, #1
    str	r1, [sp, #0]
    str	r4, [sp, #4]
    movs	r1, #255
    movs	r3, #32
    bl	ShowConfirmationPrompt
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_skip_17
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r3, #128
    add	r0, r5, #0
    and	r0, r3
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r7
    add	r0, r1, #0
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #12
    bgt	.L_skip_18
    cmp	r0, #11
    bge	.L_skip_19
    cmp	r0, #1
    beq	.L_skip_20
    b	.L_skip_21
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_18:
    cmp	r0, #16
    bne	.L_skip_21
.L_skip_19:
    ldr	r0, =0x000016FC
    movs	r1, #127
    and	r1, r5
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    movs	r3, #128
    and	r5, r3
    asr	r4, r5, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r4
    add	r2, r2, r1
    add	r2, r2, r7
    ldr	r1, [r2, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    and	r3, r1
    lsl	r3, r3, #16
    lsr	r3, r3, #23
    movs	r2, #1
    lsl	r2, r3
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #14
    str	r1, [sp, #0]
    movs	r1, #0
    str	r1, [sp, #4]
    movs	r1, #255
    movs	r3, #1
    bl	ShowConfirmationPrompt
    b	.L_skip_22
    .ltorg
.L_skip_20:
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r3, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =0x000014E3
    movs	r2, #255
    bl	F_08010C78
.L_skip_22:
    cmp	r0, #0
    ble	.L_skip_21
.L_skip_2:
    movs	r0, #1
    b	.L_skip_17
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_21:
    movs	r0, #0
.L_skip_17:
    add	sp, #8
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
