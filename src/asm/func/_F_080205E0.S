.file "_F_080205E0.S"
.thumb
F_080205E0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #40
    add	r7, r0, #0
    str	r1, [sp, #12]
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    str	r2, [sp, #16]
    movs	r0, #0
    mov	r9, r0
    movs	r1, #1
    mov	r8, r1
    ldr	r5, =PlayerDuelData
    movs	r2, #31
    mov	sl, r2
    movs	r6, #0
    add	r4, r7, #0
    add	r4, #16
.L_loop:
    ldr	r3, [sp, #12]
    cmp	r9, r3
    bne	.L_skip
    ldr	r0, [r7, #0]
    lsl	r0, r0, #11
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldrh	r1, [r7, #2]
    lsl	r0, r1, #19
.L_skip_2:
    lsr	r1, r0, #24
    lsr	r2, r1, #7
    ldr	r3, [sp, #12]
    cmp	r9, r3
    beq	.L_skip_3
    mov	r0, r8
    ldrb	r3, [r7, #0]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_4
.L_skip_3:
    strb	r1, [r4, #0]
    movs	r0, #127
    and	r0, r1
    lsl	r3, r0, #2
    add	r3, r3, r0
    lsl	r3, r3, #4
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r3, r3, r0
    add	r0, r5, #0
    add	r0, #40
    add	r0, r3, r0
    ldr	r0, [r0, #0]
    str	r0, [r4, #4]
    add	r0, r5, #0
    add	r0, #44
    add	r0, r3, r0
    ldr	r0, [r0, #0]
    str	r0, [r4, #8]
    add	r3, r3, r5
    add	r2, r3, #0
    add	r2, #48
    ldrb	r0, [r2, #0]
    lsr	r1, r0, #5
    lsl	r1, r1, #5
    mov	ip, r1
    movs	r0, #31
    ldrb	r1, [r4, #1]
    and	r0, r1
    mov	r1, ip
    orr	r0, r1
    strb	r0, [r4, #1]
    ldrb	r2, [r2, #0]
    lsl	r2, r2, #27
    lsr	r2, r2, #27
    mov	r1, sl
    and	r2, r1
    movs	r1, #32
    neg	r1, r1
    and	r0, r1
    orr	r0, r2
    strb	r0, [r4, #1]
    add	r3, #51
    ldrb	r3, [r3, #0]
    lsl	r1, r3, #26
    lsr	r1, r1, #31
    mov	r2, r8
    and	r1, r2
    lsl	r1, r1, #1
    movs	r0, #3
    neg	r0, r0
    ldrb	r3, [r4, #20]
    and	r0, r3
    b	.L_skip_5
    .ltorg
.L_skip_4:
    movs	r0, #255
    strb	r0, [r4, #0]
    str	r6, [r4, #4]
    str	r6, [r4, #8]
    strb	r6, [r4, #1]
    movs	r0, #2
    ldrb	r1, [r4, #20]
.L_skip_5:
    orr	r0, r1
    strb	r0, [r4, #20]
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r4, #20]
    and	r0, r2
    strb	r0, [r4, #20]
    str	r6, [r4, #16]
    add	r4, #24
    movs	r3, #1
    add	r9, r3
    mov	r0, r9
    cmp	r0, #1
    ble	.L_loop
    movs	r4, #1
    add	r0, r4, #0
    ldrb	r1, [r7, #0]
    and	r0, r1
    add	r2, r7, #0
    add	r2, #20
    str	r2, [sp, #28]
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r3, [sp, #12]
    sub	r0, r4, r3
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r0, r2, r1
    movs	r2, #0
    str	r2, [r0, #0]
    add	r0, r7, #0
    add	r0, #24
    add	r0, r0, r1
    str	r2, [r0, #0]
.L_skip_6:
    movs	r0, #8
    ldrb	r5, [r7, #1]
    and	r0, r5
    ldr	r1, [sp, #12]
    lsl	r1, r1, #1
    str	r1, [sp, #24]
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r2, [sp, #12]
    add	r0, r1, r2
    lsl	r0, r0, #3
    ldr	r3, [sp, #28]
    add	r0, r3, r0
    movs	r1, #0
    str	r1, [r0, #0]
.L_skip_7:
    ldr	r5, [sp, #24]
    ldr	r1, [sp, #12]
    add	r0, r5, r1
    lsl	r0, r0, #3
    mov	r8, r0
    add	r2, r7, #0
    add	r2, #28
    add	r1, r2, r0
    ldr	r5, [sp, #28]
    add	r5, r8
    ldr	r0, [r5, #0]
    str	r0, [r1, #0]
    ldr	r3, [sp, #12]
    sub	r3, r4, r3
    mov	ip, r3
    lsl	r0, r3, #1
    add	r0, ip
    lsl	r6, r0, #3
    add	r0, r2, r6
    mov	r9, r0
    ldr	r1, [sp, #28]
    add	r0, r1, r6
    ldr	r0, [r0, #0]
    mov	r3, r9
    str	r0, [r3, #0]
    mov	r0, r8
    add	r1, r7, r0
    add	r1, #36
    mov	sl, r1
    movs	r0, #3
    neg	r0, r0
    ldrb	r1, [r1, #0]
    and	r0, r1
    mov	r3, sl
    strb	r0, [r3, #0]
    add	r0, r4, #0
    ldrb	r4, [r7, #0]
    and	r0, r4
    str	r2, [sp, #32]
    cmp	r0, #0
    bne	.L_skip_8
    b	.L_skip_9
.L_skip_8:
    movs	r1, #255
    lsl	r1, r1, #5
    add	r0, r1, #0
    ldrh	r2, [r7, #2]
    orr	r0, r2
    strh	r0, [r7, #2]
    add	r1, r7, #0
    add	r1, #32
    add	r4, r1, r6
    ldr	r0, [r5, #0]
    str	r0, [r4, #0]
    movs	r5, #0
    mov	r3, r9
    str	r5, [r3, #0]
    ldr	r0, [r4, #0]
    str	r1, [sp, #36]
    cmp	r0, #0
    beq	.L_skip_10
    ldr	r1, =0x000013F7
    mov	r0, ip
    movs	r2, #255
    bl	F_08010C78
    cmp	r0, #0
    ble	.L_skip_10
    bl	F_08011270
    ldr	r1, =CARD_UMI
    cmp	r0, r1
    beq	.L_skip_11
    bl	F_08011270
    ldr	r1, =CARD_A_LEGENDARY_OCEAN
    cmp	r0, r1
    bne	.L_skip_10
.L_skip_11:
    str	r5, [r4, #0]
.L_skip_10:
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    ldr	r2, [r7, #0]
    lsl	r2, r2, #11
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
    movs	r0, #168
    lsl	r0, r0, #5
    cmp	r1, r0
    beq	.L_skip_12
    ldr	r0, =CARD_PIRANHA_ARMY
    cmp	r1, r0
    beq	.L_skip_13
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    movs	r0, #1
    ldr	r4, [sp, #12]
    sub	r0, r0, r4
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    ldr	r5, [sp, #36]
    add	r1, r5, r1
    ldr	r0, [r1, #0]
    lsr	r0, r0, #1
    b	.L_skip_15
.L_skip_13:
    movs	r0, #1
    ldr	r1, [sp, #12]
    sub	r0, r0, r1
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    ldr	r2, [sp, #36]
    add	r1, r2, r1
    ldr	r0, [r1, #0]
    lsl	r0, r0, #1
.L_skip_15:
    str	r0, [r1, #0]
.L_skip_14:
    ldr	r0, [r7, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    ldr	r1, =0x00001663
    movs	r2, #1
    movs	r3, #2
    bl	F_0801231C
    cmp	r0, #0
    beq	.L_skip_16
    movs	r0, #1
    ldr	r3, [sp, #12]
    sub	r0, r0, r3
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    ldr	r4, [sp, #36]
    add	r1, r4, r1
    movs	r0, #250
    lsl	r0, r0, #2
    str	r0, [r1, #0]
.L_skip_16:
    add	r0, r7, #0
    bl	F_080204D4
    ldr	r6, =PlayerDuelData
    movs	r0, #1
    ldr	r5, [sp, #12]
    sub	r4, r0, r5
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    add	r0, r4, #0
    mul	r0, r5
    add	r0, r0, r6
    ldr	r1, =0x00002AEB
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    cmp	r0, #0
    bge	.L_skip_17
    ldr	r3, =card_number_to_id
    ldr	r2, [r7, #0]
    lsl	r2, r2, #11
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
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r6
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldr	r1, =CARD_GRAVEKEEPER_S_VASSAL
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    beq	.L_skip_17
    lsl	r1, r4, #1
    add	r1, r1, r4
    lsl	r1, r1, #3
    add	r2, r7, r1
    add	r2, #36
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    strb	r0, [r2, #0]
    ldr	r4, [sp, #36]
    add	r1, r4, r1
    movs	r0, #0
    str	r0, [r1, #0]
.L_skip_17:
    ldr	r1, =PlayerDuelData
    movs	r0, #1
    ldr	r5, [sp, #12]
    sub	r2, r0, r5
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r0, r0, r1
    ldr	r1, =0x00002AF1
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    cmp	r0, #0
    blt	.L_skip_18
    bl	.L_F_08021A2E
.L_skip_18:
    lsl	r0, r2, #1
    add	r0, r0, r2
    lsl	r0, r0, #3
    ldr	r2, [sp, #36]
    add	r0, r2, r0
    movs	r1, #0
    str	r1, [r0, #0]
    bl	.L_F_08021A2E
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    ldr	r3, =card_number_to_id
    ldr	r0, [r7, #0]
    lsl	r4, r0, #11
    lsr	r1, r4, #24
    movs	r0, #127
    mov	ip, r0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    movs	r0, #128
    mov	sl, r0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	r9, r2
    mov	r2, r9
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    ldr	r0, =PlayerDuelData
    add	r1, r1, r0
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_ELEMENTAL_HERO_SPARKMAN
    cmp	r1, r0
    bgt	.L_skip_19
    sub	r0, #3
    cmp	r1, r0
    bge	.L_skip_20
    ldr	r0, =CARD_THE_HUNTER_WITH_7_WEAPONS
    cmp	r1, r0
    beq	.L_skip_21
    cmp	r1, r0
    bgt	.L_skip_22
    ldr	r0, =CARD_KINETIC_SOLDIER
    cmp	r1, r0
    beq	.L_skip_23
    b	.L_skip_24
    .ltorg
.L_skip_22:
    ldr	r0, =CARD_MIRAGE_KNIGHT
    cmp	r1, r0
    beq	.L_skip_25
    b	.L_skip_24
    .ltorg
.L_skip_19:
    ldr	r0, =CARD_ELEMENTAL_HERO_BUBBLEMAN
    cmp	r1, r0
    beq	.L_skip_20
    cmp	r1, r0
    bgt	.L_skip_26
    sub	r0, #48
    cmp	r1, r0
    ble	.L_skip_27
    b	.L_skip_24
.L_skip_27:
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_28
    b	.L_skip_24
.L_skip_28:
    b	.L_skip_20
    .ltorg
.L_skip_26:
    ldr	r0, =CARD_ELEMENTAL_HERO_SHINING_FLARE_WINGMAN
    cmp	r1, r0
    beq	.L_skip_20
    b	.L_skip_24
    .ltorg
.L_skip_23:
    add	r0, r7, r6
    ldrb	r0, [r0, #17]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #15
    bne	.L_skip_24
    ldr	r0, [r5, #0]
    movs	r2, #250
    lsl	r2, r2, #3
    add	r0, r0, r2
    str	r0, [r5, #0]
    add	r1, r7, #0
    add	r1, #24
    add	r1, r8
    ldr	r0, [r1, #0]
    add	r0, r0, r2
    b	.L_skip_29
.L_skip_21:
    lsr	r1, r4, #24
    mov	r0, ip
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    mov	r0, sl
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, r9
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    ldr	r3, =PlayerDuelData
    add	r1, r1, r3
    add	r0, r7, r6
    ldrb	r0, [r0, #17]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    ldrh	r1, [r1, #56]
    cmp	r1, r0
    bne	.L_skip_24
    ldr	r0, [r5, #0]
    movs	r4, #250
    lsl	r4, r4, #2
    add	r0, r0, r4
    str	r0, [r5, #0]
    b	.L_skip_24
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_25:
    ldrh	r1, [r7, #2]
    lsl	r0, r1, #19
    lsr	r0, r0, #24
    bl	F_080122EC
    ldr	r1, [r5, #0]
    add	r1, r1, r0
    str	r1, [r5, #0]
    b	.L_skip_24
.L_skip_20:
    bl	F_08011228
    ldr	r1, =CARD_SKYSCRAPER
    cmp	r0, r1
    bne	.L_skip_24
    ldr	r5, =PlayerDuelData
    ldr	r2, [r7, #0]
    lsl	r2, r2, #11
    lsr	r1, r2, #24
    movs	r3, #127
    add	r0, r3, #0
    and	r0, r1
    lsl	r4, r0, #2
    add	r4, r4, r0
    lsl	r4, r4, #4
    add	r2, r1, #0
    movs	r1, #128
    add	r0, r1, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r6, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r6
    add	r4, r4, r0
    add	r5, #40
    add	r4, r4, r5
    ldrh	r0, [r7, #2]
    lsl	r2, r0, #19
    lsr	r0, r2, #24
    and	r3, r0
    lsl	r0, r3, #2
    add	r0, r0, r3
    lsl	r0, r0, #4
    lsr	r2, r2, #24
    and	r1, r2
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    mul	r1, r6
    add	r0, r0, r1
    add	r0, r0, r5
    ldr	r1, [r4, #0]
    ldr	r0, [r0, #0]
    cmp	r1, r0
    bcs	.L_skip_24
    ldr	r2, [sp, #24]
    ldr	r3, [sp, #12]
    add	r1, r2, r3
    lsl	r1, r1, #3
    ldr	r4, [sp, #28]
    add	r1, r4, r1
    ldr	r0, [r1, #0]
    movs	r5, #250
    lsl	r5, r5, #2
    add	r0, r0, r5
.L_skip_29:
    str	r0, [r1, #0]
.L_skip_24:
    ldr	r0, [r7, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    ldr	r1, =0x0000159E
    movs	r2, #1
    movs	r3, #2
    bl	F_0801231C
    cmp	r0, #0
    beq	.L_skip_30
    movs	r1, #1
    ldr	r0, [sp, #12]
    sub	r1, r1, r0
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r1, r0, #3
    add	r0, r7, r1
    add	r0, #36
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    cmp	r0, #0
    bge	.L_skip_31
    add	r0, r7, #0
    add	r0, #24
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, =0x000009C3
    cmp	r1, r0
    bls	.L_skip_30
    ldr	r2, [sp, #24]
    ldr	r3, [sp, #12]
    add	r1, r2, r3
    lsl	r1, r1, #3
    ldr	r4, [sp, #28]
    add	r1, r4, r1
    b	.L_skip_32
    .ltorg
.L_skip_31:
    ldr	r2, [sp, #28]
    add	r0, r2, r1
    ldr	r1, [r0, #0]
    ldr	r0, =0x000009C3
    cmp	r1, r0
    bls	.L_skip_30
    ldr	r3, [sp, #24]
    ldr	r4, [sp, #12]
    add	r1, r3, r4
    lsl	r1, r1, #3
    add	r1, r2, r1
.L_skip_32:
    ldr	r0, [r1, #0]
    ldr	r5, =0x000009C4
    add	r0, r0, r5
    str	r0, [r1, #0]
.L_skip_30:
    ldr	r3, =card_number_to_id
    ldr	r0, =PlayerDuelData
    mov	r9, r0
    ldrh	r1, [r7, #2]
    lsl	r4, r1, #19
    lsr	r1, r4, #24
    movs	r5, #127
    add	r0, r5, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    movs	r6, #128
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	r8, r2
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_KINETIC_SOLDIER
    cmp	r1, r0
    beq	.L_skip_33
    cmp	r1, r0
    bgt	.L_skip_34
    ldr	r0, =CARD_DARK_ARTIST
    cmp	r1, r0
    beq	.L_skip_35
    b	.L_skip_36
    .ltorg
.L_skip_34:
    ldr	r0, =CARD_THE_HUNTER_WITH_7_WEAPONS
    cmp	r1, r0
    beq	.L_skip_37
    ldr	r0, =CARD_MIRAGE_KNIGHT
    cmp	r1, r0
    beq	.L_skip_38
    b	.L_skip_36
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_35:
    ldr	r0, [r7, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    movs	r1, #1
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_36
    movs	r0, #1
    ldr	r3, [sp, #12]
    sub	r0, r0, r3
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r2, r7, #0
    add	r2, #24
    add	r2, r2, r1
    ldr	r0, [r2, #0]
    lsr	r0, r0, #1
    str	r0, [r2, #0]
    b	.L_skip_36
.L_skip_33:
    ldr	r4, [sp, #24]
    ldr	r5, [sp, #12]
    add	r0, r4, r5
    lsl	r0, r0, #3
    add	r0, r7, r0
    ldrb	r0, [r0, #17]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #15
    bne	.L_skip_36
    movs	r0, #1
    sub	r0, r0, r5
    lsl	r2, r0, #1
    add	r2, r2, r0
    lsl	r2, r2, #3
    ldr	r0, [sp, #28]
    add	r1, r0, r2
    ldr	r0, [r1, #0]
    movs	r3, #250
    lsl	r3, r3, #3
    add	r0, r0, r3
    str	r0, [r1, #0]
    add	r1, r7, #0
    add	r1, #24
    add	r1, r1, r2
    ldr	r0, [r1, #0]
    add	r0, r0, r3
    str	r0, [r1, #0]
    b	.L_skip_36
.L_skip_37:
    lsr	r1, r4, #24
    add	r0, r5, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r9
    ldr	r3, [sp, #24]
    ldr	r4, [sp, #12]
    add	r0, r3, r4
    lsl	r0, r0, #3
    add	r0, r7, r0
    ldrb	r0, [r0, #17]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    ldrh	r1, [r1, #56]
    cmp	r1, r0
    bne	.L_skip_36
    movs	r0, #1
    sub	r0, r0, r4
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    ldr	r5, [sp, #28]
    add	r1, r5, r1
    ldr	r0, [r1, #0]
    movs	r2, #250
    lsl	r2, r2, #2
    add	r0, r0, r2
    str	r0, [r1, #0]
    b	.L_skip_36
.L_skip_38:
    movs	r0, #1
    ldr	r3, [sp, #12]
    sub	r0, r0, r3
    lsl	r3, r0, #1
    add	r3, r3, r0
    lsl	r3, r3, #3
    ldr	r4, [sp, #28]
    add	r3, r4, r3
    ldr	r4, =card_stats
    ldr	r2, [r7, #0]
    lsl	r2, r2, #11
    lsr	r1, r2, #24
    add	r0, r5, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r5, r8
    mul	r5, r0
    add	r0, r5, #0
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #23
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #1
    ldr	r0, [r3, #0]
    add	r0, r0, r1
    str	r0, [r3, #0]
.L_skip_36:
    ldr	r0, [sp, #16]
    cmp	r0, #0
    beq	.L_skip_39
    ldr	r1, [sp, #24]
    ldr	r2, [sp, #12]
    add	r0, r1, r2
    lsl	r0, r0, #3
    ldr	r3, [sp, #28]
    add	r0, r3, r0
    movs	r1, #0
    str	r1, [r0, #0]
.L_skip_39:
    ldr	r4, [sp, #24]
    ldr	r5, [sp, #12]
    add	r0, r4, r5
    lsl	r0, r0, #3
    ldr	r1, [sp, #32]
    add	r6, r1, r0
    ldr	r2, [sp, #28]
    add	r2, r2, r0
    mov	r8, r2
    ldr	r0, [r2, #0]
    str	r0, [r6, #0]
    movs	r1, #1
    sub	r1, r1, r5
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r5, r0, #3
    ldr	r3, [sp, #32]
    add	r1, r3, r5
    ldr	r4, [sp, #28]
    add	r4, r4, r5
    mov	r9, r4
    ldr	r0, [r4, #0]
    str	r0, [r1, #0]
    add	r0, r7, r5
    add	r0, #36
    mov	sl, r0
    ldrb	r2, [r0, #0]
    lsl	r0, r2, #30
    cmp	r0, #0
    bge	.L_skip_40
    add	r0, r7, #0
    add	r0, #24
    add	r0, r0, r5
    ldr	r0, [r0, #0]
    str	r0, [r1, #0]
.L_skip_40:
    ldr	r0, [r7, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    ldr	r1, =0x00001238
    movs	r2, #1
    movs	r3, #2
    bl	F_0801231C
    add	r4, r0, #0
    mov	r3, r9
    ldr	r0, [r3, #0]
    bl	F_080E22EC
    add	r1, r0, #0
    mul	r1, r4
    ldr	r0, [r6, #0]
    add	r0, r0, r1
    str	r0, [r6, #0]
    ldr	r0, [r7, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    ldr	r1, =0x0000159E
    movs	r2, #1
    movs	r3, #2
    bl	F_0801231C
    cmp	r0, #0
    beq	.L_skip_41
    mov	r4, sl
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #30
    cmp	r0, #0
    bge	.L_skip_42
    add	r0, r7, #0
    add	r0, #24
    add	r0, r0, r5
    ldr	r1, [r0, #0]
    ldr	r0, =0x000009C3
    cmp	r1, r0
    bls	.L_skip_41
    mov	r5, r8
    ldr	r0, [r5, #0]
    ldr	r1, =0x000009C4
    add	r0, r0, r1
    str	r0, [r5, #0]
    b	.L_skip_41
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_42:
    mov	r2, r9
    ldr	r1, [r2, #0]
    ldr	r0, =0x000009C3
    cmp	r1, r0
    bls	.L_skip_41
    mov	r3, r8
    ldr	r0, [r3, #0]
    ldr	r4, =0x000009C4
    add	r0, r0, r4
    str	r0, [r3, #0]
.L_skip_41:
    ldrh	r5, [r7, #2]
    lsl	r0, r5, #19
    lsr	r0, r0, #24
    ldr	r1, =0x0000159E
    movs	r2, #1
    movs	r3, #2
    bl	F_0801231C
    cmp	r0, #0
    beq	.L_skip_43
    ldr	r1, [sp, #24]
    ldr	r2, [sp, #12]
    add	r0, r1, r2
    lsl	r1, r0, #3
    add	r0, r7, r1
    add	r0, #36
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    cmp	r0, #0
    bge	.L_skip_44
    add	r0, r7, #0
    add	r0, #24
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, =0x000009C3
    cmp	r1, r0
    bls	.L_skip_43
    movs	r0, #1
    sub	r0, r0, r2
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    ldr	r3, [sp, #28]
    add	r1, r3, r1
    ldr	r0, [r1, #0]
    ldr	r4, =0x000009C4
    add	r0, r0, r4
    b	.L_skip_45
    .ltorg
.L_skip_44:
    ldr	r5, [sp, #28]
    add	r0, r5, r1
    ldr	r1, [r0, #0]
    ldr	r0, =0x000009C3
    cmp	r1, r0
    bls	.L_skip_43
    movs	r0, #1
    ldr	r1, [sp, #12]
    sub	r0, r0, r1
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r5, r1
    ldr	r0, [r1, #0]
    ldr	r2, =0x000009C4
    add	r0, r0, r2
.L_skip_45:
    str	r0, [r1, #0]
.L_skip_43:
    ldr	r3, [sp, #24]
    ldr	r4, [sp, #12]
    add	r0, r3, r4
    lsl	r5, r0, #3
    ldr	r0, [sp, #32]
    add	r1, r0, r5
    movs	r0, #1
    sub	r4, r0, r4
    mov	r8, r4
    lsl	r0, r4, #1
    add	r0, r8
    lsl	r3, r0, #3
    ldr	r2, [sp, #32]
    add	r0, r2, r3
    ldr	r4, [r1, #0]
    ldr	r0, [r0, #0]
    cmp	r4, r0
    beq	.L_skip_46
    b	.L_skip_47
.L_skip_46:
    add	r0, r7, r3
    add	r6, r0, #0
    add	r6, #36
    ldrb	r3, [r6, #0]
    lsl	r0, r3, #30
    add	r1, r7, #0
    add	r1, #32
    str	r1, [sp, #36]
    cmp	r0, #0
    bge	.L_skip_48
    b	.L_skip_49
.L_skip_48:
    cmp	r4, #0
    bne	.L_skip_50
    b	.L_skip_49
.L_skip_50:
    add	r0, r7, r5
    movs	r3, #0
    add	r4, r0, #0
    add	r4, #36
    ldrb	r2, [r4, #0]
    lsl	r0, r2, #30
    cmp	r0, #0
    blt	.L_skip_51
    movs	r3, #1
.L_skip_51:
    movs	r1, #1
    movs	r5, #2
    neg	r5, r5
    mov	r9, r5
    mov	r0, r9
    and	r0, r2
    orr	r0, r3
    strb	r0, [r4, #0]
    ldrb	r0, [r6, #0]
    orr	r1, r0
    strb	r1, [r6, #0]
    ldr	r2, [r7, #0]
    lsl	r2, r2, #11
    lsr	r1, r2, #24
    movs	r3, #127
    mov	ip, r3
    mov	r0, ip
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r5, #128
    mov	sl, r5
    mov	r0, sl
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r5
    add	r1, r1, r0
    ldr	r0, =PlayerDuelData
    add	r1, r1, r0
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldr	r3, =CARD_KAISER_GLIDER
    ldrh	r0, [r0, #0]
    cmp	r0, r3
    bne	.L_skip_52
    mov	r0, r9
    ldrb	r2, [r4, #0]
    and	r0, r2
    strb	r0, [r4, #0]
.L_skip_52:
    ldrh	r0, [r7, #2]
    lsl	r2, r0, #19
    lsr	r1, r2, #24
    mov	r0, ip
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    mov	r0, sl
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r5
    add	r1, r1, r0
    ldr	r2, =PlayerDuelData
    add	r1, r1, r2
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r5, =card_number_to_id
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    cmp	r0, r3
    bne	.L_skip_53
    mov	r0, r9
    ldrb	r1, [r6, #0]
    and	r0, r1
    strb	r0, [r6, #0]
.L_skip_53:
    ldr	r5, =0x000015EC
    ldr	r0, [sp, #12]
    add	r1, r5, #0
    movs	r2, #255
    bl	F_08010C78
    cmp	r0, #0
    ble	.L_skip_54
    mov	r0, r9
    ldrb	r2, [r4, #0]
    and	r0, r2
    strb	r0, [r4, #0]
.L_skip_54:
    mov	r0, r8
    add	r1, r5, #0
    movs	r2, #255
    bl	F_08010C78
    cmp	r0, #0
    bgt	.L_skip_55
    b	.L_skip_49
.L_skip_55:
    mov	r0, r9
    ldrb	r3, [r6, #0]
    and	r0, r3
    strb	r0, [r6, #0]
    b	.L_skip_49
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_47:
    cmp	r4, r0
    bhi	.L_skip_56
    b	.L_skip_57
.L_skip_56:
    movs	r4, #0
    str	r4, [sp, #20]
    add	r0, r7, r3
    add	r0, #36
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    cmp	r0, #0
    blt	.L_skip_58
    movs	r5, #1
    str	r5, [sp, #20]
.L_skip_58:
    ldr	r0, [r7, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    bl	F_080202DC
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_59
    movs	r0, #1
    str	r0, [sp, #20]
.L_skip_59:
    add	r0, sp, #8
    movs	r1, #0
    strh	r1, [r0, #0]
    strh	r1, [r0, #2]
    mov	r9, r1
    add	r1, r7, #0
    add	r1, #32
    str	r1, [sp, #36]
    b	.L_skip_60
.L_loop_2:
    mov	r4, r9
    lsl	r2, r4, #1
    lsr	r0, r3, #24
    mov	r1, r8
    and	r1, r0
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    add	r2, r2, r0
    lsr	r1, r3, #24
    add	r0, r5, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r1, ip
    mul	r1, r0
    add	r0, r1, #0
    add	r2, r2, r0
    mov	r0, sl
    add	r0, #64
    add	r2, r2, r0
    ldrb	r4, [r2, #0]
    ldrh	r2, [r2, #0]
    lsr	r6, r2, #8
    movs	r0, #15
    and	r6, r0
    ldr	r2, =card_number_to_id
    add	r0, r4, #0
    mov	r3, r8
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    and	r5, r4
    asr	r0, r5, #7
    mov	r5, ip
    mul	r5, r0
    add	r0, r5, #0
    add	r1, r1, r0
    add	r1, sl
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r2
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_PITCH_DARK_DRAGON
    cmp	r1, r0
    beq	.L_skip_61
    cmp	r1, r0
    bgt	.L_skip_62
    ldr	r0, =CARD_FAIRY_METEOR_CRUSH
    cmp	r1, r0
    beq	.L_skip_63
    add	r0, #142
    cmp	r1, r0
    beq	.L_skip_63
    b	.L_skip_64
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_62:
    movs	r0, #177
    lsl	r0, r0, #5
    cmp	r1, r0
    beq	.L_skip_61
    add	r0, #5
    cmp	r1, r0
    bne	.L_skip_64
.L_skip_63:
    add	r0, r4, #0
    movs	r1, #31
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_64
    cmp	r6, #1
    bne	.L_skip_64
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #31
    sub	r0, r6, r0
    lsl	r0, r0, #1
    add	r0, sp
    add	r0, #8
    strh	r6, [r0, #0]
    b	.L_skip_64
    .ltorg
.L_skip_61:
    add	r0, r4, #0
    movs	r1, #31
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_64
    cmp	r6, #2
    bne	.L_skip_64
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r0, r1, r0
    lsl	r0, r0, #1
    add	r0, sp
    add	r0, #8
    strh	r1, [r0, #0]
.L_skip_64:
    movs	r0, #1
    add	r9, r0
.L_skip_60:
    ldr	r1, =PlayerDuelData
    mov	sl, r1
    ldr	r0, [r7, #0]
    lsl	r3, r0, #11
    lsr	r1, r3, #24
    movs	r2, #127
    mov	r8, r2
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    movs	r5, #128
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	ip, r4
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, sl
    add	r1, #62
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    cmp	r9, r0
    bge	.L_skip_65
    b	.L_loop_2
.L_skip_65:
    movs	r0, #1
    ldr	r3, [sp, #12]
    sub	r2, r0, r3
    lsl	r1, r2, #1
    mov	r0, sp
    add	r0, r0, r1
    add	r0, #8
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_66
    movs	r4, #1
    str	r4, [sp, #20]
.L_skip_66:
    ldr	r0, [sp, #24]
    add	r0, sp
    add	r0, #8
    ldrh	r0, [r0, #0]
    add	r3, r1, r2
    cmp	r0, #0
    beq	.L_skip_67
    ldr	r5, [sp, #24]
    ldr	r0, [sp, #12]
    add	r1, r5, r0
    lsl	r1, r1, #3
    ldr	r4, [sp, #36]
    add	r2, r4, r1
    ldr	r5, [sp, #32]
    add	r1, r5, r1
    lsl	r0, r3, #3
    add	r0, r5, r0
    ldr	r1, [r1, #0]
    ldr	r0, [r0, #0]
    sub	r1, r1, r0
    str	r1, [r2, #0]
.L_skip_67:
    ldr	r0, [sp, #20]
    cmp	r0, #0
    beq	.L_skip_68
    lsl	r1, r3, #3
    ldr	r4, [sp, #36]
    add	r2, r4, r1
    ldr	r5, [sp, #24]
    ldr	r4, [sp, #12]
    add	r0, r5, r4
    lsl	r0, r0, #3
    ldr	r5, [sp, #32]
    add	r0, r5, r0
    add	r1, r5, r1
    ldr	r0, [r0, #0]
    ldr	r1, [r1, #0]
    sub	r0, r0, r1
    str	r0, [r2, #0]
.L_skip_68:
    lsl	r1, r3, #3
    add	r1, r7, r1
    add	r1, #36
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    b	.L_skip_49
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_57:
    add	r2, r7, #0
    add	r2, #32
    add	r1, r2, r5
    sub	r0, r0, r4
    str	r0, [r1, #0]
    add	r0, r7, r3
    add	r0, #36
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    str	r2, [sp, #36]
    cmp	r0, #0
    blt	.L_skip_69
    add	r1, r7, r5
    add	r1, #36
    movs	r0, #1
    ldrb	r3, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
.L_skip_69:
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    ldrh	r0, [r7, #2]
    lsl	r2, r0, #19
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
    ldr	r0, =CARD_THOUSAND_NEEDLES
    cmp	r1, r0
    beq	.L_skip_70
    cmp	r1, r0
    bgt	.L_skip_71
    ldr	r0, =CARD_GIANT_AXE_MUMMY
    cmp	r1, r0
    beq	.L_skip_72
    b	.L_skip_73
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_71:
    ldr	r0, =CARD_DES_KANGAROO
    cmp	r1, r0
    beq	.L_skip_74
    b	.L_skip_73
    .ltorg
.L_skip_72:
    movs	r0, #96
    ldrb	r1, [r7, #3]
    and	r0, r1
    cmp	r0, #32
    bne	.L_skip_73
    b	.L_skip_75
.L_skip_70:
    movs	r0, #32
    ldrb	r3, [r7, #3]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_73
    add	r1, r7, r5
    add	r1, #36
    movs	r0, #1
    ldrb	r4, [r1, #0]
    orr	r0, r4
    b	.L_skip_76
.L_skip_74:
    movs	r0, #32
    ldrb	r1, [r7, #3]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_73
.L_skip_75:
    add	r1, r7, r5
    add	r1, #36
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
.L_skip_76:
    strb	r0, [r1, #0]
.L_skip_73:
    ldr	r2, =PlayerDuelData
    movs	r0, #1
    ldr	r3, [sp, #12]
    sub	r0, r0, r3
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r0, r0, r2
    ldr	r4, =0x00002AEB
    add	r0, r0, r4
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    cmp	r0, #0
    bge	.L_skip_49
    ldr	r5, [sp, #24]
    add	r0, r5, r3
    lsl	r0, r0, #3
    add	r0, r7, r0
    add	r0, #36
    movs	r1, #1
    ldrb	r2, [r0, #0]
    orr	r1, r2
    strb	r1, [r0, #0]
.L_skip_49:
    ldr	r3, =card_number_to_id
    ldr	r4, =PlayerDuelData
    mov	r9, r4
    ldr	r0, [r7, #0]
    lsl	r4, r0, #11
    lsr	r1, r4, #24
    movs	r5, #127
    mov	r8, r5
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    movs	r6, #128
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_DARK_FLARE_KNIGHT
    cmp	r1, r0
    bne	.L_skip_77
    b	.L_skip_78
.L_skip_77:
    cmp	r1, r0
    bgt	.L_skip_79
    ldr	r0, =0x000013CB
    cmp	r1, r0
    bne	.L_skip_80
    b	.L_skip_81
.L_skip_80:
    cmp	r1, r0
    bgt	.L_skip_82
    movs	r0, #138
    lsl	r0, r0, #5
    cmp	r1, r0
    beq	.L_skip_83
    ldr	r0, =CARD_SATELLITE_CANNON
    cmp	r1, r0
    beq	.L_skip_84
    b	.L_skip_85
    .ltorg
.L_skip_82:
    movs	r0, #168
    lsl	r0, r0, #5
    cmp	r1, r0
    bne	.L_skip_86
    b	.L_skip_87
.L_skip_86:
    cmp	r1, r0
    bgt	.L_skip_88
    sub	r0, #132
    cmp	r1, r0
    beq	.L_skip_89
    b	.L_skip_85
.L_skip_88:
    ldr	r0, =CARD_F_G_D
    cmp	r1, r0
    bne	.L_skip_90
    b	.L_skip_91
.L_skip_90:
    b	.L_skip_85
    .ltorg
.L_skip_79:
    ldr	r0, =CARD_BIG_CORE
    cmp	r1, r0
    bne	.L_skip_92
    b	.L_skip_93
.L_skip_92:
    cmp	r1, r0
    bgt	.L_skip_94
    ldr	r0, =CARD_EXODIA_NECROSS
    cmp	r1, r0
    bne	.L_skip_95
    b	.L_skip_93
.L_skip_95:
    ldr	r0, =0x00001770
    b	.L_skip_96
    .ltorg
.L_skip_94:
    ldr	r0, =CARD_GYROID
    cmp	r1, r0
    bne	.L_skip_97
    b	.L_skip_98
.L_skip_97:
    cmp	r1, r0
    bgt	.L_skip_99
    sub	r0, #156
    b	.L_skip_96
    .ltorg
.L_skip_99:
    ldr	r0, =0x00001913
.L_skip_96:
    cmp	r1, r0
    bne	.L_skip_100
    b	.L_skip_93
.L_skip_100:
    b	.L_skip_85
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_83:
    ldrh	r1, [r7, #2]
    lsl	r0, r1, #19
    lsr	r0, r0, #24
    movs	r1, #2
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_101
    b	.L_skip_85
.L_skip_101:
    movs	r0, #1
    ldr	r2, [sp, #12]
    sub	r0, r0, r2
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r7, r1
    add	r1, #36
    movs	r0, #1
    ldrb	r3, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
    b	.L_skip_85
.L_skip_84:
    ldrh	r4, [r7, #2]
    lsl	r2, r4, #19
    lsr	r1, r2, #24
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r9
    add	r1, #49
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    cmp	r0, #7
    bls	.L_skip_102
    b	.L_skip_85
.L_skip_102:
    ldr	r5, [sp, #24]
    ldr	r1, [sp, #12]
    add	r0, r5, r1
    b	.L_skip_103
.L_skip_81:
    ldr	r3, [sp, #24]
    ldr	r4, [sp, #12]
    add	r2, r3, r4
    lsl	r2, r2, #3
    add	r1, r7, r2
    add	r1, #36
    movs	r0, #2
    neg	r0, r0
    ldrb	r5, [r1, #0]
    and	r0, r5
    strb	r0, [r1, #0]
    ldr	r0, [sp, #36]
    add	r2, r0, r2
    movs	r0, #0
    str	r0, [r2, #0]
    b	.L_skip_85
.L_skip_89:
    movs	r1, #1
    ldr	r2, [sp, #12]
    sub	r1, r1, r2
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    ldr	r3, [sp, #28]
    add	r0, r3, r0
    ldr	r1, [r0, #0]
    ldr	r0, =0x0000076B
    cmp	r1, r0
    bhi	.L_skip_104
    b	.L_skip_85
.L_skip_104:
    ldr	r4, [sp, #24]
    add	r0, r4, r2
    b	.L_skip_105
    .ltorg
.L_skip_87:
    movs	r0, #1
    ldr	r1, [sp, #12]
    sub	r0, r0, r1
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    ldr	r2, [sp, #36]
    add	r1, r2, r1
    ldr	r0, [r1, #0]
    lsr	r0, r0, #1
    str	r0, [r1, #0]
    b	.L_skip_85
.L_skip_91:
    ldrh	r3, [r7, #2]
    lsl	r0, r3, #19
    lsr	r0, r0, #24
    movs	r1, #5
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_106
    ldrh	r4, [r7, #2]
    lsl	r0, r4, #19
    lsr	r0, r0, #24
    movs	r1, #3
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_106
    ldrh	r5, [r7, #2]
    lsl	r0, r5, #19
    lsr	r0, r0, #24
    movs	r1, #4
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_106
    ldrh	r1, [r7, #2]
    lsl	r0, r1, #19
    lsr	r0, r0, #24
    movs	r1, #6
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_106
    ldrh	r2, [r7, #2]
    lsl	r0, r2, #19
    lsr	r0, r0, #24
    movs	r1, #2
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_85
.L_skip_106:
    ldr	r3, [sp, #24]
    ldr	r4, [sp, #12]
    add	r0, r3, r4
.L_skip_105:
    lsl	r0, r0, #3
    add	r0, r7, r0
    add	r0, #36
    movs	r1, #2
    neg	r1, r1
    ldrb	r5, [r0, #0]
    and	r1, r5
    strb	r1, [r0, #0]
    b	.L_skip_85
.L_skip_78:
    ldr	r1, [sp, #24]
    ldr	r2, [sp, #12]
    add	r0, r1, r2
    lsl	r0, r0, #3
    ldr	r3, [sp, #36]
    add	r0, r3, r0
    movs	r1, #0
    str	r1, [r0, #0]
    b	.L_skip_85
.L_skip_93:
    ldr	r4, [sp, #24]
    ldr	r5, [sp, #12]
    add	r0, r4, r5
.L_skip_103:
    lsl	r0, r0, #3
    add	r0, r7, r0
    add	r0, #36
    movs	r1, #2
    neg	r1, r1
    ldrb	r2, [r0, #0]
    and	r1, r2
    strb	r1, [r0, #0]
    b	.L_skip_85
.L_skip_98:
    lsr	r0, r4, #24
    movs	r1, #14
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_85
    ldr	r3, [sp, #24]
    ldr	r4, [sp, #12]
    add	r0, r3, r4
    lsl	r0, r0, #3
    add	r0, r7, r0
    add	r0, #36
    movs	r1, #2
    neg	r1, r1
    ldrb	r5, [r0, #0]
    and	r1, r5
    strb	r1, [r0, #0]
    ldr	r0, =UnkRam_02020C20
    cmp	r7, r0
    bne	.L_skip_85
    movs	r0, #60
    cmp	r4, #0
    beq	.L_skip_107
    ldr	r0, =0x0000803C
.L_skip_107:
    ldr	r1, [r7, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    movs	r2, #14
    bl	DrawDialogueNumber
.L_skip_85:
    movs	r1, #1
    ldr	r0, [sp, #12]
    sub	r1, r1, r0
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r7, r0
    add	r4, r0, #0
    add	r4, #36
    movs	r1, #5
    neg	r1, r1
    add	r0, r1, #0
    ldrb	r2, [r4, #0]
    and	r0, r2
    strb	r0, [r4, #0]
    ldr	r3, [sp, #24]
    ldr	r5, [sp, #12]
    add	r0, r3, r5
    lsl	r0, r0, #3
    add	r0, r7, r0
    add	r0, #36
    ldrb	r2, [r0, #0]
    and	r1, r2
    strb	r1, [r0, #0]
    ldr	r0, [r7, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    ldr	r1, =0x00001392
    movs	r2, #1
    movs	r3, #2
    bl	F_0801231C
    cmp	r0, #0
    beq	.L_skip_108
    ldr	r3, =PlayerDuelData
    ldrh	r5, [r7, #2]
    lsl	r2, r5, #19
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
    add	r1, #48
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #27
    cmp	r0, #1
    bne	.L_skip_108
    movs	r0, #4
    ldrb	r1, [r4, #0]
    orr	r0, r1
    strb	r0, [r4, #0]
.L_skip_108:
    ldrh	r2, [r7, #2]
    lsl	r0, r2, #19
    lsr	r0, r0, #24
    ldr	r1, =0x00001392
    movs	r2, #1
    movs	r3, #2
    bl	F_0801231C
    cmp	r0, #0
    beq	.L_skip_109
    ldr	r3, =PlayerDuelData
    ldr	r2, [r7, #0]
    lsl	r2, r2, #11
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
    add	r1, #48
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #27
    cmp	r0, #1
    bne	.L_skip_109
    ldr	r3, [sp, #24]
    ldr	r4, [sp, #12]
    add	r0, r3, r4
    lsl	r0, r0, #3
    add	r0, r7, r0
    add	r0, #36
    movs	r1, #4
    ldrb	r5, [r0, #0]
    orr	r1, r5
    strb	r1, [r0, #0]
.L_skip_109:
    ldr	r3, =card_number_to_id
    ldr	r0, =PlayerDuelData
    mov	r9, r0
    ldrh	r1, [r7, #2]
    lsl	r4, r1, #19
    lsr	r1, r4, #24
    movs	r5, #127
    add	r0, r5, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    movs	r6, #128
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	r8, r2
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_DARK_FLARE_KNIGHT
    cmp	r1, r0
    bne	.L_skip_110
    b	.L_skip_111
.L_skip_110:
    cmp	r1, r0
    bgt	.L_skip_112
    ldr	r0, =CARD_SATELLITE_CANNON
    cmp	r1, r0
    bne	.L_skip_113
    b	.L_skip_114
.L_skip_113:
    cmp	r1, r0
    bgt	.L_skip_115
    sub	r0, #26
    cmp	r1, r0
    beq	.L_skip_116
    add	r0, #8
    cmp	r1, r0
    beq	.L_skip_117
    b	.L_skip_118
    .ltorg
.L_skip_115:
    movs	r0, #168
    lsl	r0, r0, #5
    cmp	r1, r0
    bne	.L_skip_119
    b	.L_skip_120
.L_skip_119:
    cmp	r1, r0
    bgt	.L_skip_121
    sub	r0, #132
    cmp	r1, r0
    bne	.L_skip_122
    b	.L_skip_123
.L_skip_122:
    b	.L_skip_118
.L_skip_121:
    ldr	r0, =CARD_F_G_D
    cmp	r1, r0
    bne	.L_skip_124
    b	.L_skip_125
.L_skip_124:
    b	.L_skip_118
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_112:
    ldr	r0, =CARD_BIG_CORE
    cmp	r1, r0
    bne	.L_skip_126
    b	.L_skip_127
.L_skip_126:
    cmp	r1, r0
    bgt	.L_skip_128
    ldr	r0, =CARD_EXODIA_NECROSS
    cmp	r1, r0
    bne	.L_skip_129
    b	.L_skip_127
.L_skip_129:
    ldr	r0, =0x00001770
    b	.L_skip_130
    .ltorg
.L_skip_128:
    ldr	r0, =CARD_GYROID
    cmp	r1, r0
    bne	.L_skip_131
    b	.L_skip_132
.L_skip_131:
    cmp	r1, r0
    bgt	.L_skip_133
    sub	r0, #156
    b	.L_skip_130
    .ltorg
.L_skip_133:
    ldr	r0, =0x00001913
.L_skip_130:
    cmp	r1, r0
    bne	.L_skip_134
    b	.L_skip_127
.L_skip_134:
    b	.L_skip_118
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_116:
    ldr	r3, [sp, #24]
    ldr	r4, [sp, #12]
    add	r0, r3, r4
    lsl	r0, r0, #3
    ldr	r5, [sp, #36]
    add	r1, r5, r0
    ldr	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_skip_135
    b	.L_skip_118
.L_skip_135:
    lsl	r0, r0, #1
    str	r0, [r1, #0]
    b	.L_skip_118
.L_skip_117:
    lsr	r1, r4, #24
    add	r0, r5, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r9
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    bge	.L_skip_136
    b	.L_skip_118
.L_skip_136:
    movs	r0, #1
    ldr	r3, [sp, #12]
    sub	r0, r0, r3
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r7, r1
    add	r1, #36
    movs	r0, #2
    neg	r0, r0
    ldrb	r4, [r1, #0]
    and	r0, r4
    strb	r0, [r1, #0]
    b	.L_skip_118
.L_skip_114:
    ldr	r2, [r7, #0]
    lsl	r2, r2, #11
    lsr	r1, r2, #24
    add	r0, r5, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r5, r8
    mul	r5, r0
    add	r0, r5, #0
    add	r1, r1, r0
    add	r1, r9
    add	r1, #49
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    cmp	r0, #7
    bls	.L_skip_137
    b	.L_skip_118
.L_skip_137:
    movs	r0, #1
    ldr	r1, [sp, #12]
    sub	r0, r0, r1
    b	.L_skip_138
.L_skip_123:
    ldr	r3, [sp, #24]
    ldr	r4, [sp, #12]
    add	r0, r3, r4
    lsl	r0, r0, #3
    ldr	r5, [sp, #28]
    add	r0, r5, r0
    ldr	r1, [r0, #0]
    ldr	r0, =0x0000076B
    cmp	r1, r0
    bls	.L_skip_118
    movs	r0, #1
    sub	r0, r0, r4
    b	.L_skip_138
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_120:
    ldr	r3, [sp, #24]
    ldr	r4, [sp, #12]
    add	r1, r3, r4
    lsl	r1, r1, #3
    ldr	r5, [sp, #36]
    add	r1, r5, r1
    ldr	r0, [r1, #0]
    lsr	r0, r0, #1
    str	r0, [r1, #0]
    b	.L_skip_118
.L_skip_125:
    ldr	r0, [r7, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    movs	r1, #5
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_139
    ldr	r0, [r7, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    movs	r1, #3
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_139
    ldr	r0, [r7, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    movs	r1, #4
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_139
    ldr	r0, [r7, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    movs	r1, #6
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_139
    ldr	r0, [r7, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    movs	r1, #2
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_118
.L_skip_139:
    movs	r0, #1
    ldr	r1, [sp, #12]
    sub	r0, r0, r1
    b	.L_skip_138
.L_skip_111:
    movs	r0, #1
    ldr	r3, [sp, #12]
    sub	r0, r0, r3
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    ldr	r4, [sp, #36]
    add	r1, r4, r1
    movs	r0, #0
    str	r0, [r1, #0]
    b	.L_skip_118
.L_skip_127:
    movs	r0, #1
    ldr	r5, [sp, #12]
    sub	r0, r0, r5
.L_skip_138:
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r7, r1
    add	r1, #36
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    b	.L_skip_118
.L_skip_132:
    lsr	r0, r4, #24
    movs	r1, #14
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_118
    movs	r0, #1
    ldr	r3, [sp, #12]
    sub	r0, r0, r3
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r7, r1
    add	r1, #36
    ldrb	r2, [r1, #0]
    lsl	r0, r2, #31
    cmp	r0, #0
    beq	.L_skip_118
    movs	r0, #2
    neg	r0, r0
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r0, =UnkRam_02020C20
    cmp	r7, r0
    bne	.L_skip_118
    movs	r0, #60
    cmp	r3, #1
    beq	.L_skip_140
    ldr	r0, =0x0000803C
.L_skip_140:
    ldrh	r4, [r7, #2]
    lsl	r1, r4, #19
    lsr	r1, r1, #24
    movs	r2, #14
    bl	DrawDialogueNumber
.L_skip_118:
    movs	r0, #1
    ldr	r5, [sp, #12]
    sub	r0, r0, r5
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    ldr	r0, [sp, #36]
    add	r4, r0, r1
    ldr	r0, [r4, #0]
    cmp	r0, #0
    beq	.L_skip_141
    ldr	r0, [r7, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    ldr	r1, =0x00001663
    movs	r2, #1
    movs	r3, #2
    bl	F_0801231C
    cmp	r0, #0
    beq	.L_skip_141
    movs	r0, #250
    lsl	r0, r0, #2
    str	r0, [r4, #0]
.L_skip_141:
    ldr	r1, [sp, #24]
    ldr	r2, [sp, #12]
    add	r0, r1, r2
    lsl	r0, r0, #3
    ldr	r3, [sp, #36]
    add	r4, r3, r0
    ldr	r0, [r4, #0]
    cmp	r0, #0
    beq	.L_skip_142
    ldrh	r5, [r7, #2]
    lsl	r0, r5, #19
    lsr	r0, r0, #24
    ldr	r1, =0x00001663
    movs	r2, #1
    movs	r3, #2
    bl	F_0801231C
    cmp	r0, #0
    beq	.L_skip_142
    movs	r0, #250
    lsl	r0, r0, #2
    str	r0, [r4, #0]
.L_skip_142:
    ldr	r6, =PlayerDuelData
    movs	r0, #1
    ldr	r1, [sp, #12]
    sub	r4, r0, r1
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    add	r0, r4, #0
    mul	r0, r5
    add	r0, r0, r6
    ldr	r2, =0x00002AEB
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    cmp	r0, #0
    bge	.L_skip_143
    ldr	r3, =card_number_to_id
    ldr	r2, [r7, #0]
    lsl	r2, r2, #11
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
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r6
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldr	r1, =CARD_GRAVEKEEPER_S_VASSAL
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    beq	.L_skip_143
    lsl	r1, r4, #1
    add	r1, r1, r4
    lsl	r1, r1, #3
    add	r2, r7, r1
    add	r2, #36
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    strb	r0, [r2, #0]
    ldr	r4, [sp, #36]
    add	r1, r4, r1
    movs	r0, #0
    str	r0, [r1, #0]
.L_skip_143:
    add	r0, r7, #0
    bl	F_080204D4
    ldrh	r5, [r7, #2]
    lsl	r0, r5, #19
    lsr	r0, r0, #24
    ldr	r4, =0x000017FF
    add	r1, r4, #0
    movs	r2, #1
    movs	r3, #8
    bl	F_0801231C
    cmp	r0, #0
    beq	.L_skip_144
    movs	r0, #1
    ldr	r1, [sp, #12]
    sub	r0, r0, r1
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r7, r1
    add	r1, #36
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_skip_144:
    ldr	r0, [r7, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    add	r1, r4, #0
    movs	r2, #1
    movs	r3, #8
    bl	F_0801231C
    cmp	r0, #0
    beq	.L_skip_145
    ldr	r3, [sp, #24]
    ldr	r4, [sp, #12]
    add	r0, r3, r4
    lsl	r0, r0, #3
    add	r0, r7, r0
    add	r0, #36
    movs	r1, #2
    neg	r1, r1
    ldrb	r5, [r0, #0]
    and	r1, r5
    strb	r1, [r0, #0]
.L_skip_145:
    ldr	r1, =PlayerDuelData
    movs	r0, #1
    ldr	r3, [sp, #12]
    sub	r2, r0, r3
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r0, r0, r1
    ldr	r4, =0x00002AF1
    add	r0, r0, r4
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    cmp	r0, #0
    bge	.L_skip_146
    lsl	r0, r2, #1
    add	r0, r0, r2
    lsl	r0, r0, #3
    ldr	r5, [sp, #36]
    add	r0, r5, r0
    movs	r1, #0
    str	r1, [r0, #0]
.L_skip_146:
    lsl	r0, r2, #1
    add	r0, r0, r2
    lsl	r0, r0, #3
    ldr	r1, [sp, #36]
    add	r4, r1, r0
    ldr	r0, [r4, #0]
    cmp	r0, #0
    beq	.L_skip_147
    ldr	r1, =0x000013F7
    add	r0, r2, #0
    movs	r2, #255
    bl	F_08010C78
    cmp	r0, #0
    ble	.L_skip_147
    bl	F_08011270
    add	r1, r0, #0
    ldr	r0, =CARD_UMI
    cmp	r1, r0
    beq	.L_skip_148
    ldr	r0, =CARD_A_LEGENDARY_OCEAN
    cmp	r1, r0
    bne	.L_skip_147
.L_skip_148:
    movs	r0, #0
    str	r0, [r4, #0]
.L_skip_147:
    ldr	r2, [sp, #24]
    ldr	r3, [sp, #12]
    add	r0, r2, r3
    lsl	r0, r0, #3
    ldr	r5, [sp, #36]
    add	r4, r5, r0
    ldr	r0, [r4, #0]
    cmp	r0, #0
    beq	.L_skip_149
    ldr	r1, =0x000013F7
    add	r0, r3, #0
    movs	r2, #255
    bl	F_08010C78
    cmp	r0, #0
    ble	.L_skip_149
    bl	F_08011270
    add	r1, r0, #0
    ldr	r0, =CARD_UMI
    cmp	r1, r0
    beq	.L_skip_150
    ldr	r0, =CARD_A_LEGENDARY_OCEAN
    cmp	r1, r0
    bne	.L_skip_149
.L_skip_150:
    movs	r0, #0
    str	r0, [r4, #0]
.L_skip_149:
    movs	r0, #0
    mov	r9, r0
    movs	r5, #1
    ldr	r4, [sp, #36]
.L_loop_3:
    add	r2, r5, #0
    mov	r1, r9
    lsl	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r0, #135
    lsl	r0, r0, #1
    str	r0, [sp, #0]
    str	r5, [sp, #4]
    ldr	r0, =CARD_SPIRIT_BARRIER
    movs	r1, #255
    movs	r3, #32
    bl	ShowConfirmationPrompt
    cmp	r0, #0
    beq	.L_skip_151
    mov	r0, r9
    bl	F_08010BEC
    cmp	r0, #0
    ble	.L_skip_151
    movs	r0, #0
    str	r0, [r4, #0]
.L_skip_151:
    add	r4, #24
    movs	r2, #1
    add	r9, r2
    mov	r3, r9
    cmp	r3, #1
    ble	.L_loop_3
.L_F_08021A2E:
    add	sp, #40
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
