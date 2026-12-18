.file "conditionFusionFromGraveyard.S"
.thumb
@ Condition (card_effect_table +16) of Miracle Fusion and Dragon's Mirror: whether the
@ activating player has a Fusion Deck monster they could summon.  r0 = the activating
@ card (u16 card ref: bit 0 player, bits 1-7 slot, bit 8 owner).  Walks the player's
@ Fusion Deck list (PlayerDuelData + 0x29A4, count in bits 4-10 of the halfword at
@ +0x1E; "Fusion Deck" because Polymerization's condition walks the same list), sorted
@ by card number so each card is tried once, and returns 1 for the first candidate
@ that passes the card's own test and has materials (BuildTargetListCondition):
@   Miracle Fusion  - the candidate is an Elemental Hero (a hard-coded ordinal set)
@   Dragon's Mirror - the candidate's race is Dragon
@ The card is told apart by its ordinal, not by data in the effect table.
@ Stack: sp+0 list copy, sp+32 BuildTargetListCondition buffer, sp+160 card ref,
@ sp+164 last card number tried, sp+168 "swapped" flag, sp+172 player byte.
ConditionFusionFromGraveyard:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #176
    str	r0, [sp, #160]
    movs	r0, #0
    str	r0, [sp, #164]
    ldr	r0, [sp, #160]
    bl	ConditionTokenSummon   @ general activation gate (also used by Polymerization)
    cmp	r0, #0
    bne	.L_gate_ok
    b	.L_return_false
.L_gate_ok:
    @ copy the player's Fusion Deck list (one card ref per byte) to sp+0
    movs	r4, #0
    ldr	r1, =PlayerDuelData
    ldr	r2, [sp, #160]
    ldrb	r3, [r2, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r0, r0, r1
    ldrh	r0, [r0, #30]
    lsl	r0, r0, #21
    lsr	r0, r0, #25
    add	r1, sp, #172
    strb	r3, [r1, #0]
    cmp	r4, r0
    bge	.L_copy_done
    ldr	r7, =PlayerDuelData
    add	r5, r2, #0
    add	r2, r7, #0
    ldr	r0, =0x000029A4   @ Fusion Deck list
    add	r6, r2, r0
.L_copy_loop:
    mov	r1, sp
    add	r2, r1, r4
    lsl	r1, r3, #31
    lsr	r0, r1, #31
    mul	r0, r5
    add	r0, r4, r0
    add	r0, r0, r6
    ldrb	r0, [r0, #0]
    strb	r0, [r2, #0]
    add	r4, #1
    lsr	r1, r1, #31
    add	r0, r1, #0
    mul	r0, r5
    add	r0, r0, r7
    ldrh	r0, [r0, #30]
    lsl	r0, r0, #21
    lsr	r0, r0, #25
    cmp	r4, r0
    blt	.L_copy_loop
.L_copy_done:
    add	r0, sp, #172
    ldrb	r2, [r0, #0]
    lsl	r2, r2, #31
    mov	sl, r2
    @ bubble sort the copy by card number (instance +0x24, bits 0-14)
.L_sort_pass:
    movs	r1, #0
    str	r1, [sp, #168]
    movs	r4, #0
    mov	r2, sl
    lsr	r0, r2, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    ldr	r2, =PlayerDuelData
    add	r0, r0, r2
    ldrh	r0, [r0, #30]
    lsl	r0, r0, #21
    lsr	r0, r0, #25
    sub	r0, #1
    cmp	r4, r0
    bge	.L_sort_pass_done
    add	r0, r2, #0
    mov	ip, r0
    movs	r2, #127
    mov	r9, r2
    movs	r0, #128
    mov	r8, r0
    add	r7, r1, #0
.L_sort_step:
    mov	r1, sp
    add	r6, r1, r4
    ldrb	r2, [r6, #0]
    mov	r0, r9
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    mov	r0, r8
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r7
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r2, r1, #17
    add	r5, r4, #1
    mov	r0, sp
    add	r4, r0, r5
    ldrb	r3, [r4, #0]
    mov	r0, r9
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    mov	r0, r8
    and	r0, r3
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r7
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    cmp	r2, r0
    bls	.L_no_swap
    ldrb	r0, [r6, #0]
    strb	r3, [r6, #0]
    strb	r0, [r4, #0]
    movs	r1, #1
    str	r1, [sp, #168]
.L_no_swap:
    add	r4, r5, #0
    mov	r2, sl
    lsr	r0, r2, #31
    mul	r0, r7
    add	r0, ip
    ldrh	r0, [r0, #30]
    lsl	r0, r0, #21
    lsr	r0, r0, #25
    sub	r0, #1
    cmp	r4, r0
    blt	.L_sort_step
.L_sort_pass_done:
    ldr	r0, [sp, #168]
    cmp	r0, #0
    bne	.L_sort_pass
    @ try each distinct card of the sorted list
    movs	r4, #0
    ldr	r1, =PlayerDuelData
    mov	r8, r1
    add	r2, sp, #172
    ldrb	r2, [r2, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r7
    add	r0, r8
    ldrh	r0, [r0, #30]
    lsl	r0, r0, #21
    lsr	r0, r0, #25
    cmp	r4, r0
    blt	.L_scan
    b	.L_return_false
.L_scan:
    movs	r0, #127
    mov	sl, r0
    movs	r1, #128
    mov	r9, r1
.L_scan_loop:
    mov	r2, sp
    add	r0, r2, r4
    ldrb	r5, [r0, #0]
    add	r0, r5, #0
    mov	r1, sl
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r5, #0
    mov	r2, r9
    and	r0, r2
    asr	r0, r0, #7
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r8
    ldrh	r1, [r1, #36]
    lsl	r3, r1, #17
    lsr	r0, r3, #17
    ldr	r1, [sp, #164]
    cmp	r0, r1                @ same card as the previous entry: skip
    beq	.L_scan_next
    add	r2, r0, #0
    str	r2, [sp, #164]
    @ which card is activating? (card number -> ordinal)
    ldr	r6, =card_number_to_id
    ldr	r0, [sp, #160]
    ldrh	r0, [r0, #0]
    lsl	r2, r0, #23
    lsr	r1, r2, #24
    mov	r0, sl
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    mov	r0, r9
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r8
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r6
    ldrh	r1, [r0, #0]
    movs	r0, #CARD_MIRACLE_FUSION >> 5
    lsl	r0, r0, #5            @ CARD_MIRACLE_FUSION
    cmp	r1, r0
    beq	.L_miracle_fusion
    add	r0, #1                @ CARD_DRAGON_S_MIRROR
    cmp	r1, r0
    beq	.L_dragons_mirror
    b	.L_scan_next
    .ltorg
.L_miracle_fusion:
    @ the candidate must be an Elemental Hero: Avian..Sparkman, Flame Wingman,
    @ Thunder Giant, Bubbleman or Shining Flare Wingman
    lsr	r0, r3, #16
    add	r0, r0, r6
    ldrh	r1, [r0, #0]         @ candidate ordinal
    ldr	r0, =CARD_ELEMENTAL_HERO_THUNDER_GIANT
    cmp	r1, r0
    bgt	.L_above_thunder_giant
    sub	r0, #1                @ CARD_ELEMENTAL_HERO_FLAME_WINGMAN
    cmp	r1, r0
    bge	.L_candidate_ok
    sub	r0, #CARD_ELEMENTAL_HERO_FLAME_WINGMAN - CARD_ELEMENTAL_HERO_SPARKMAN
    cmp	r1, r0
    bgt	.L_scan_next
    sub	r0, #CARD_ELEMENTAL_HERO_SPARKMAN - CARD_ELEMENTAL_HERO_AVIAN
    cmp	r1, r0
    blt	.L_scan_next
    b	.L_candidate_ok
    .ltorg
.L_above_thunder_giant:
    ldr	r0, =CARD_ELEMENTAL_HERO_BUBBLEMAN
    cmp	r1, r0
    beq	.L_candidate_ok
    add	r0, #CARD_ELEMENTAL_HERO_SHINING_FLARE_WINGMAN - CARD_ELEMENTAL_HERO_BUBBLEMAN
    cmp	r1, r0
    bne	.L_scan_next
.L_candidate_ok:
    add	r1, sp, #172
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #31
.L_check_materials:              @ BuildTargetListCondition(player, card ref, sp+32)
    lsr	r0, r0, #31
    add	r1, r5, #0
    add	r2, sp, #32
    bl	BuildTargetListCondition
    cmp	r0, #0
    beq	.L_scan_next
    movs	r0, #1
    b	.L_return
    .ltorg
.L_dragons_mirror:
    @ the candidate's race (card_stats word, bits 20-24) must be Dragon
    ldr	r1, =card_stats
    lsr	r0, r3, #15
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #0x1F00000 >> 17
    lsl	r1, r1, #17           @ race mask 0x1F00000
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #TYPE_DRAGON
    bne	.L_scan_next
    add	r2, sp, #172
    ldrb	r2, [r2, #0]
    lsl	r0, r2, #31
    b	.L_check_materials
    .ltorg
.L_scan_next:
    add	r4, #1
    ldr	r0, =PlayerDuelData
    mov	r8, r0
    ldr	r2, [sp, #160]
    ldrb	r1, [r2, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r7
    add	r0, r8
    ldrh	r0, [r0, #30]
    lsl	r0, r0, #21
    lsr	r0, r0, #25
    add	r2, sp, #172
    strb	r1, [r2, #0]
    cmp	r4, r0
    bge	.L_return_false
    b	.L_scan_loop
.L_return_false:
    movs	r0, #0
.L_return:
    add	sp, #176
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
