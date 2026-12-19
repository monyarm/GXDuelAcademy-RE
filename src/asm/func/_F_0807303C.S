.file "_F_0807303C.S"
.thumb
F_0807303C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    add	r6, r1, #0
    movs	r7, #255
    ldr	r0, =0x000003E7
    mov	r8, r0
    movs	r5, #0
    ldr	r1, =PlayerDuelData
    mov	sl, r1
    ldr	r0, =UnkRam_02024D73 - PlayerDuelData
    add	r0, sl
    ldrb	r0, [r0, #0]
    lsr	r2, r0, #7
    ldr	r1, =UnkRam_02024D74 - PlayerDuelData
    add	r1, sl
    movs	r0, #63
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    mov	ip, sl
    cmp	r5, r0
    bge	.L_skip
    mov	r9, r2
.L_loop_2:
    ldr	r2, =UnkRam_0202757C
    add	r0, r5, r2
    ldrb	r3, [r0, #0]
    movs	r0, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    ldr	r4, =PlayerDuelData
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    movs	r1, #0
    add	r2, r5, #1
    str	r2, [sp, #0]
    lsr	r0, r0, #16
    ldr	r4, =card_number_to_id
    add	r0, r0, r4
    ldrh	r2, [r0, #0]
    ldr	r0, =ai_group_recycling_monsters
.L_loop:
    ldrh	r4, [r0, #0]
    cmp	r2, r4
    bne	.L_skip_2
    cmp	r3, r6
    beq	.L_skip_2
    cmp	r8, r1
    ble	.L_skip_2
    mov	r8, r1
    add	r7, r5, #0
.L_skip_2:
    add	r0, #2
    add	r1, #1
    cmp	r1, #2
    bls	.L_loop
    ldr	r5, [sp, #0]
    ldr	r1, =UnkRam_02024D74 - PlayerDuelData
    add	r1, sl
    movs	r0, #63
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #1
    mov	r1, r9
    orr	r0, r1
    cmp	r5, r0
    blt	.L_loop_2
.L_skip:
    cmp	r7, #255
    beq	.L_skip_3
    ldr	r0, =UnkRam_0202757C - PlayerDuelData
    add	r0, ip
    add	r0, r7, r0
    ldrb	r7, [r0, #0]
    add	r0, r7, #0
    b	.L_skip_4
    .ltorg
.L_skip_3:
    mov	r3, ip
    ldr	r2, =UnkRam_02024D73 - PlayerDuelData
    add	r0, r3, r2
    ldrb	r0, [r0, #0]
    lsr	r2, r0, #7
    ldr	r4, =UnkRam_02024D74 - PlayerDuelData
    add	r1, r3, r4
    movs	r0, #63
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #1
    beq	.L_skip_5
    cmp	r0, #1
    bgt	.L_skip_6
    cmp	r0, #0
    beq	.L_skip_7
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    cmp	r0, #2
    beq	.L_skip_9
    b	.L_skip_8
.L_skip_5:
    ldr	r1, =UnkRam_0202757C - PlayerDuelData
    add	r0, r3, r1
    ldrb	r0, [r0, #0]
    cmp	r0, r6
    bne	.L_skip_4
.L_skip_7:
    movs	r0, #255
    b	.L_skip_4
    .ltorg
.L_skip_9:
    ldr	r0, =UnkRam_0202757C - PlayerDuelData
    add	r0, ip
    ldrb	r0, [r0, #0]
    cmp	r0, r6
    bne	.L_skip_4
    ldr	r0, =0x0000532D
    add	r0, ip
    ldrb	r0, [r0, #0]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    bl	F_080E5740
    ldr	r4, =PlayerDuelData
    ldr	r2, =UnkRam_02024D73 - PlayerDuelData
    add	r1, r4, r2
    ldrb	r1, [r1, #0]
    lsr	r3, r1, #7
    ldr	r1, =UnkRam_02024D74 - PlayerDuelData
    add	r2, r4, r1
    movs	r1, #63
    ldrb	r2, [r2, #0]
    and	r1, r2
    lsl	r1, r1, #1
    orr	r1, r3
    bl	__modsi3
    ldr	r2, =UnkRam_0202757C - PlayerDuelData
    add	r4, r4, r2
    add	r0, r0, r4
    ldrb	r0, [r0, #0]
    cmp	r0, r6
    beq	.L_skip_8
.L_skip_4:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
