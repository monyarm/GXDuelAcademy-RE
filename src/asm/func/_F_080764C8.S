.file "_F_080764C8.S"
.thumb
F_080764C8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    add	r6, r1, #0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    movs	r7, #0
    movs	r3, #0
    ldr	r0, =PlayerDuelData
    mov	sl, r0
    movs	r1, #224
    lsl	r1, r1, #4
    mov	r9, r1
.L_loop:
    ldr	r0, =UnkRam_0202786B - PlayerDuelData
    add	r0, sl
    add	r0, r3, r0
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip
    movs	r5, #127
    and	r5, r4
    add	r0, r5, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip
    mov	r0, r8
    lsl	r2, r0, #24
    add	r0, r4, #0
    movs	r1, #2
    lsr	r2, r2, #24
    str	r3, [sp, #0]
    bl	F_08010814
    lsl	r0, r0, #16
    ldr	r3, [sp, #0]
    cmp	r0, #0
    beq	.L_skip
    lsl	r0, r5, #2
    add	r0, r0, r5
    lsl	r0, r0, #4
    lsr	r2, r4, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, sl
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_Y_DRAGON_HEAD
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_3
    sub	r0, #48
    cmp	r1, r0
    beq	.L_skip_4
    b	.L_skip
    .ltorg
.L_skip_3:
    ldr	r0, =CARD_Z_METAL_TANK
    cmp	r1, r0
    beq	.L_skip_5
    b	.L_skip
    .ltorg
.L_skip_4:
    movs	r0, #1
    orr	r7, r0
    mov	r0, r9
    orr	r4, r0
    strh	r4, [r6, #4]
    b	.L_skip
.L_skip_2:
    movs	r0, #2
    orr	r7, r0
    mov	r1, r9
    orr	r4, r1
    strh	r4, [r6, #6]
    b	.L_skip
.L_skip_5:
    movs	r0, #4
    orr	r7, r0
    mov	r0, r9
    orr	r4, r0
    strh	r4, [r6, #8]
.L_skip:
    add	r3, #1
    cmp	r3, #4
    ble	.L_loop
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    movs	r1, #127
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r2, #128
    mov	r0, r8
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
    ldrh	r2, [r0, #0]
    ldr	r0, =CARD_XYZ_DRAGON_CANNON
    cmp	r2, r0
    beq	.L_skip_6
    cmp	r2, r0
    bgt	.L_skip_7
    sub	r0, #3
    cmp	r2, r0
    beq	.L_skip_8
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r0, =CARD_XZ_TANK_CANNON
    cmp	r2, r0
    beq	.L_skip_10
    add	r0, #1
    cmp	r2, r0
    beq	.L_skip_11
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    movs	r0, #3
    and	r7, r0
    cmp	r7, #3
    bne	.L_skip_9
    sub	r0, #124
    ldrb	r1, [r6, #3]
    and	r0, r1
    movs	r1, #16
    b	.L_skip_12
.L_skip_10:
    movs	r0, #5
    and	r7, r0
    cmp	r7, #5
    bne	.L_skip_9
    ldrh	r0, [r6, #8]
    strh	r0, [r6, #6]
    movs	r0, #121
    neg	r0, r0
    ldrb	r1, [r6, #3]
    and	r0, r1
    movs	r1, #16
    b	.L_skip_12
.L_skip_11:
    movs	r0, #6
    and	r7, r0
    cmp	r7, #6
    bne	.L_skip_9
    ldrh	r0, [r6, #8]
    strh	r0, [r6, #4]
    movs	r0, #121
    neg	r0, r0
    ldrb	r1, [r6, #3]
    and	r0, r1
    movs	r1, #16
    b	.L_skip_12
.L_skip_6:
    cmp	r7, #7
    bne	.L_skip_9
    movs	r0, #121
    neg	r0, r0
    ldrb	r1, [r6, #3]
    and	r0, r1
    movs	r1, #24
.L_skip_12:
    orr	r0, r1
    strb	r0, [r6, #3]
    movs	r0, #1
    b	.L_skip_13
.L_skip_9:
    movs	r0, #0
.L_skip_13:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
