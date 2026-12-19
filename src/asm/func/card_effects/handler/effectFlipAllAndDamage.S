.file "effectFlipAllAndDamage.S"
.thumb
EffectFlipAllAndDamage:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    mov	r9, r0
    movs	r0, #8
    mov	r1, r9
    ldrb	r1, [r1, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =EffectContext
    ldr	r2, =0x000007C6
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    cmp	r0, #127
    beq	.L_skip_3
    cmp	r0, #128
    beq	.L_skip_4
    b	.L_skip_2
.L_skip_4:
    movs	r6, #0
    ldr	r7, =PlayerDuelData
    movs	r0, #11
    mov	sl, r0
.L_loop_2:
    movs	r5, #0
    add	r1, r6, #1
    mov	r8, r1
    mov	r4, sl
    mul	r4, r6
.L_loop:
    add	r0, r5, r4
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_5
    movs	r1, #127
    and	r1, r3
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_5
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r3, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r7
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_5
    mov	r1, r9
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    add	r1, r3, #0
    movs	r2, #0
    bl	F_0801A2BC
.L_skip_5:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop
    mov	r6, r8
    cmp	r6, #1
    ble	.L_loop_2
    movs	r0, #127
    b	.L_skip_6
    .ltorg
.L_skip_3:
    movs	r7, #0
    movs	r6, #0
    ldr	r3, =PlayerDuelData
    ldr	r2, =card_number_to_id
    mov	sl, r2
.L_loop_4:
    movs	r5, #0
    add	r0, r6, #1
    mov	r8, r0
.L_loop_3:
    movs	r0, #11
    mul	r0, r6
    add	r0, r5, r0
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r1, r3, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    cmp	r2, #255
    beq	.L_skip_7
    movs	r1, #127
    and	r1, r2
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_7
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r4, r0, r3
    ldrh	r1, [r4, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    str	r3, [sp, #0]
    bl	F_080DD1CC
    ldr	r3, [sp, #0]
    cmp	r0, #0
    beq	.L_skip_8
    add	r7, #1
.L_skip_8:
    ldrh	r4, [r4, #36]
    lsl	r0, r4, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldrh	r2, [r0, #0]
    ldr	r0, =CARD_ORD_5935
    cmp	r2, r0
    beq	.L_skip_9
    cmp	r2, r0
    bgt	.L_skip_10
    sub	r0, #249
    cmp	r2, r0
    beq	.L_skip_9
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    ldr	r0, =CARD_RED_GADGET_STRONGHOLD
    cmp	r2, r0
    bne	.L_skip_7
.L_skip_9:
    add	r7, #1
.L_skip_7:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop_3
    mov	r6, r8
    cmp	r6, #1
    ble	.L_loop_4
    cmp	r7, #0
    ble	.L_skip_11
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    mov	r0, r9
    ldrh	r0, [r0, #0]
    lsl	r2, r0, #23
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
    ldr	r0, =CARD_CEASEFIRE
    cmp	r1, r0
    beq	.L_skip_12
    ldr	r0, =CARD_THE_SPELL_ABSORBING_LIFE
    cmp	r1, r0
    beq	.L_skip_13
    b	.L_skip_11
    .ltorg
.L_skip_12:
    mov	r2, r9
    ldrb	r2, [r2, #0]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    lsl	r1, r7, #5
    sub	r1, r1, r7
    lsl	r1, r1, #2
    add	r1, r1, r7
    lsl	r1, r1, #2
    bl	F_0801ABF0
    b	.L_skip_11
.L_skip_13:
    mov	r1, r9
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    lsl	r1, r7, #1
    add	r1, r1, r7
    lsl	r1, r1, #3
    add	r1, r1, r7
    lsl	r1, r1, #4
    bl	F_0801AD6C
.L_skip_11:
    movs	r0, #120
    b	.L_skip_6
.L_skip_2:
    movs	r0, #0
.L_skip_6:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
