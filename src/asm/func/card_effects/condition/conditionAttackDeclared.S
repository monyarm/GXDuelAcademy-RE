.file "conditionAttackDeclared.S"
.thumb
ConditionAttackDeclared:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    sub	sp, #8
    add	r4, r0, #0
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    bl	F_08010BEC
    ldrb	r2, [r4, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    movs	r7, #1
    sub	r0, r7, r0
    bl	F_08010BEC
    ldr	r0, =PlayerDuelData
    mov	r9, r0
    ldrh	r2, [r4, #4]
    movs	r1, #127
    mov	r8, r1
    mov	r0, r8
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r5, #128
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	ip, r2
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r9
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r5, #0
    and	r0, r1
    lsl	r0, r0, #16
    ldrb	r1, [r4, #0]
    lsl	r6, r1, #31
    lsr	r0, r0, #23
    lsr	r1, r6, #31
    cmp	r0, r1
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r3, =card_number_to_id
    ldrh	r0, [r4, #0]
    lsl	r2, r0, #23
    lsr	r1, r2, #24
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_MASK_OF_WEAKNESS
    cmp	r1, r0
    beq	.L_skip_3
    cmp	r1, r0
    bgt	.L_skip_4
    ldr	r0, =CARD_NEGATE_ATTACK
    cmp	r1, r0
    beq	.L_skip_3
    cmp	r1, r0
    bgt	.L_skip_5
    sub	r0, #112
    cmp	r1, r0
    beq	.L_skip_6
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r0, =CARD_MIRROR_FORCE
    cmp	r1, r0
    beq	.L_skip_6
    add	r0, #105
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldr	r0, =CARD_SAKURETSU_ARMOR
    cmp	r1, r0
    beq	.L_skip_3
    cmp	r1, r0
    bgt	.L_skip_8
    ldr	r0, =CARD_MAGIC_CYLINDER
    cmp	r1, r0
    beq	.L_skip_3
    ldr	r0, =0x00001575
.L_skip_7:
    cmp	r1, r0
    beq	.L_skip_3
    b	.L_skip_2
    .ltorg
.L_skip_8:
    ldr	r0, =CARD_DARK_MIRROR_FORCE
    cmp	r1, r0
    beq	.L_skip_9
    add	r0, #136
    cmp	r1, r0
    bne	.L_skip_2
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r0, r1, r0
    add	r2, r1, #0
    lsl	r2, r0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r0, #6
    str	r0, [sp, #0]
    str	r1, [sp, #4]
    movs	r0, #0
    movs	r1, #255
    movs	r3, #1
    bl	ShowConfirmationPrompt
    cmp	r0, #0
    bne	.L_skip_3
    b	.L_skip_2
.L_skip_9:
    lsr	r0, r6, #31
    sub	r0, r7, r0
    add	r2, r7, #0
    lsl	r2, r0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r0, #11
    str	r0, [sp, #0]
    str	r7, [sp, #4]
    movs	r0, #0
    movs	r1, #255
    movs	r3, #1
    bl	ShowConfirmationPrompt
    cmp	r0, #0
    beq	.L_skip_2
.L_skip_3:
    movs	r0, #1
    b	.L_skip_10
.L_skip_2:
    movs	r0, #0
.L_skip_10:
    add	sp, #8
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
