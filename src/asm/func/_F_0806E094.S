.file "_F_0806E094.S"
.thumb
F_0806E094:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    mov	r8, r0
    mov	r9, r1
    movs	r6, #0
    movs	r7, #0
    ldr	r3, =PlayerDuelData
    ldr	r0, =card_number_to_id
    mov	sl, r0
.L_loop:
    movs	r0, #11
    mov	r1, r8
    mul	r1, r0
    add	r0, r1, #0
    add	r0, r7, r0
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r1, r3, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip
    movs	r5, #127
    and	r5, r4
    add	r0, r5, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip
    mov	r0, r9
    lsl	r2, r0, #16
    add	r0, r4, #0
    movs	r1, #2
    lsr	r2, r2, #16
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
    add	r0, r0, r3
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldrh	r2, [r0, #0]
    ldr	r0, =CARD_BETA_THE_MAGNET_WARRIOR
    cmp	r2, r0
    beq	.L_skip_2
    cmp	r2, r0
    bgt	.L_skip_3
    sub	r0, #19
    cmp	r2, r0
    beq	.L_skip_4
    b	.L_skip
    .ltorg
.L_skip_3:
    ldr	r0, =CARD_GAMMA_THE_MAGNET_WARRIOR
    cmp	r2, r0
    beq	.L_skip_5
    b	.L_skip
    .ltorg
.L_skip_4:
    movs	r0, #1
    orr	r6, r0
    b	.L_skip
.L_skip_2:
    movs	r0, #2
    b	.L_skip_6
.L_skip_5:
    movs	r0, #4
.L_skip_6:
    orr	r6, r0
    lsl	r0, r6, #16
    lsr	r6, r0, #16
.L_skip:
    add	r7, #1
    cmp	r7, #4
    ble	.L_loop
    cmp	r6, #7
    beq	.L_skip_7
    movs	r7, #0
    ldr	r4, =PlayerDuelData
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r5
    add	r2, r0, r4
    ldrb	r0, [r2, #27]
    lsr	r1, r0, #7
    ldrb	r3, [r2, #28]
    movs	r0, #63
    and	r0, r3
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r7, r0
    bge	.L_skip_8
    ldr	r1, =card_number_to_id
    mov	sl, r1
    mov	ip, r4
    add	r4, r5, #0
    ldr	r0, =UnkRam_02024A74 - PlayerDuelData
    add	r0, ip
    mov	r9, r0
    add	r5, r2, #0
.L_loop_2:
    mov	r0, r8
    mul	r0, r4
    add	r0, r7, r0
    add	r0, r9
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r4
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_BETA_THE_MAGNET_WARRIOR
    cmp	r1, r0
    beq	.L_skip_9
    cmp	r1, r0
    bgt	.L_skip_10
    sub	r0, #19
    cmp	r1, r0
    beq	.L_skip_11
    b	.L_skip_12
    .ltorg
.L_skip_10:
    ldr	r0, =CARD_GAMMA_THE_MAGNET_WARRIOR
    cmp	r1, r0
    beq	.L_skip_13
    b	.L_skip_12
    .ltorg
.L_skip_11:
    movs	r0, #1
    orr	r6, r0
    b	.L_skip_12
.L_skip_9:
    movs	r0, #2
    b	.L_skip_14
.L_skip_13:
    movs	r0, #4
.L_skip_14:
    orr	r6, r0
    lsl	r0, r6, #16
    lsr	r6, r0, #16
.L_skip_12:
    add	r7, #1
    ldrb	r2, [r5, #27]
    lsr	r1, r2, #7
    movs	r0, #63
    and	r0, r3
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r7, r0
    blt	.L_loop_2
.L_skip_8:
    cmp	r6, #7
    bne	.L_skip_15
    movs	r0, #1
    cmp	r0, #0
    bne	.L_skip_16
    mov	r0, r8
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    bgt	.L_skip_7
.L_skip_15:
    movs	r0, #0
    b	.L_skip_16
.L_skip_7:
    movs	r0, #1
.L_skip_16:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
