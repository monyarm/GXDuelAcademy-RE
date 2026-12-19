.file "conditionRedEyesBChick.S"
.thumb
ConditionRedEyesBChick:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r4, r0, #0
    mov	r8, r1
    ldr	r6, =PlayerDuelData
    ldrh	r0, [r4, #0]
    lsl	r3, r0, #23
    lsr	r1, r3, #24
    movs	r5, #127
    add	r0, r5, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    movs	r0, #128
    mov	ip, r0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r1, r6
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r5, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    lsr	r1, r3, #24
    add	r0, r5, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    mov	r0, ip
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r1, r6
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip
    add	r0, r4, #0
    mov	r1, r8
    bl	ConditionCanActivate
    cmp	r0, #0
    beq	.L_skip
    add	r0, r4, #0
    mov	r1, r8
    bl	ConditionSendToGraveyard
    cmp	r0, #0
    bne	.L_skip_2
    b	.L_skip
    .ltorg
.L_loop:
    movs	r0, #1
    b	.L_return
.L_skip_2:
    movs	r5, #0
    ldrb	r4, [r4, #0]
    lsl	r3, r4, #31
    lsr	r0, r3, #31
    add	r1, r0, #0
    mul	r1, r7
    add	r1, r1, r6
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r5, r0
    bge	.L_skip
    ldr	r0, =card_number_to_id
    mov	r8, r0
    add	r4, r7, #0
    ldr	r0, =UnkRam_02024A74 - PlayerDuelData
    add	r7, r6, r0
.L_loop_2:
    lsr	r0, r3, #31
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r5, r1
    add	r1, r1, r7
    movs	r0, #127
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    lsr	r0, r3, #31
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r5, r1
    add	r1, r1, r7
    movs	r0, #128
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r4
    add	r2, r2, r0
    add	r2, r2, r6
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r8
    ldr	r1, =CARD_RED_EYES_B_DRAGON
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    beq	.L_loop
    add	r5, #1
    lsr	r0, r3, #31
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r1, r6
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r5, r0
    blt	.L_loop_2
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
