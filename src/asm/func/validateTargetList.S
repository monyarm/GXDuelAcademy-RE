.file "validateTargetList.S"
.thumb
ValidateTargetList:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #24
    str	r0, [sp, #0]
    str	r2, [sp, #4]
    str	r3, [sp, #8]
    ldr	r0, [sp, #56]
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    mov	r8, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #12]
    movs	r0, #0
    mov	r9, r0
    mov	r0, r8
    bl	CardTypeClassifier
    add	r4, r0, #0
    ldr	r0, [sp, #0]
    bl	CountEmptyFieldSlots
    movs	r1, #0
    cmp	r0, #0
    ble	.L_skip
    movs	r1, #1
.L_skip:
    str	r1, [sp, #16]
    movs	r0, #127
    mov	r1, r8
    and	r0, r1
    sub	r0, #100
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #26
    bls	.L_skip_2
    cmp	r4, #0
    blt	.L_skip_2
    ldr	r0, =card_type_category_lut
    lsl	r1, r4, #4
    add	r0, r1, r0
    ldrb	r0, [r0, #2]
    lsl	r0, r0, #29
    lsr	r0, r0, #29
    movs	r7, #0
    str	r1, [sp, #20]
    cmp	r0, #2
    bne	.L_skip_3
    movs	r7, #4
.L_skip_3:
    movs	r6, #0
    ldr	r2, [sp, #8]
    cmp	r9, r2
    bge	.L_skip_4
    movs	r0, #128
    mov	sl, r0
.L_loop:
    ldr	r1, [sp, #4]
    add	r0, r1, r6
    ldrb	r3, [r0, #0]
    add	r0, r3, #0
    movs	r2, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r3, #0
    mov	r2, sl
    and	r0, r2
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    ldr	r0, =PlayerDuelData
    add	r1, r1, r0
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    movs	r1, #127
    and	r1, r0
    cmp	r1, #13
    beq	.L_skip_5
    cmp	r1, #13
    bgt	.L_skip_6
    cmp	r1, #0
    beq	.L_skip_5
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    cmp	r1, #15
    bne	.L_skip_2
.L_skip_5:
    movs	r5, #127
    add	r0, r3, #0
    and	r0, r5
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    add	r0, r3, #0
    mov	r1, sl
    and	r0, r1
    asr	r0, r0, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r2, r0
    ldr	r0, =PlayerDuelData
    add	r4, r2, r0
    ldr	r1, [r4, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    mov	r0, sl
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, [sp, #0]
    cmp	r0, r1
    bne	.L_skip_2
    add	r0, r3, #0
    mov	r1, r8
    add	r2, r7, #0
    bl	TargetingModeFilter
    cmp	r0, #0
    ble	.L_skip_7
    orr	r7, r0
    movs	r2, #1
    add	r9, r2
    ldr	r1, [r4, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r5, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_8
    movs	r0, #1
    str	r0, [sp, #16]
.L_skip_8:
    ldr	r1, [sp, #12]
    cmp	r1, #0
    beq	.L_skip_9
    ldr	r0, =card_type_category_lut
    ldr	r2, [sp, #20]
    add	r0, r2, r0
    ldrb	r0, [r0, #2]
    lsl	r0, r0, #29
    lsr	r0, r0, #29
    cmp	r9, r0
    ble	.L_skip_9
.L_skip_2:
    movs	r0, #0
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r0, [sp, #12]
    cmp	r0, #0
    bne	.L_skip_2
.L_skip_9:
    add	r6, #1
    ldr	r1, [sp, #8]
    cmp	r6, r1
    blt	.L_loop
.L_skip_4:
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    mov	r2, r8
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldr	r1, =CARD_F_G_D
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_11
    mov	r0, r9
    cmp	r0, #4
    bgt	.L_skip_12
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    cmp	r7, #7
    bne	.L_skip_2
.L_skip_12:
    ldr	r1, [sp, #16]
    cmp	r1, #0
    beq	.L_skip_2
    ldr	r2, [sp, #12]
    cmp	r2, #0
    beq	.L_skip_13
    ldr	r0, =card_type_category_lut
    ldr	r1, [sp, #20]
    add	r0, r1, r0
    ldrb	r0, [r0, #2]
    lsl	r0, r0, #29
    lsr	r0, r0, #29
    cmp	r9, r0
    bgt	.L_skip_2
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    ldr	r0, =card_type_category_lut
    ldr	r2, [sp, #20]
    add	r0, r2, r0
    ldrb	r0, [r0, #2]
    lsl	r0, r0, #29
    lsr	r0, r0, #29
.L_skip_14:
    cmp	r9, r0
    blt	.L_skip_2
    movs	r0, #1
.L_skip_10:
    add	sp, #24
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
