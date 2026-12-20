.file "markMonsterCanAttack.S"
.thumb
MarkMonsterCanAttack:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r0, =UnkRam_020214E0
    mov	r8, r0
    ldrh	r1, [r0, #2]
    movs	r5, #128
    add	r0, r5, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r6, r0, #23
    movs	r4, #127
    add	r7, r4, #0
    and	r7, r1
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #10
    bl	SetCardFlag
    ldr	r3, =card_number_to_id
    ldr	r2, =Duelist
    mov	r0, r8
    ldrh	r1, [r0, #2]
    and	r4, r1
    lsl	r0, r4, #2
    add	r0, r0, r4
    lsl	r0, r0, #4
    and	r5, r1
    lsl	r5, r5, #16
    lsr	r5, r5, #23
    ldr	r1, =DUELIST_SIZE
    mul	r1, r5
    add	r0, r0, r1
    add	r0, r0, r2
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_GIANT_ORC
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    bgt	.L_skip_2
    ldr	r0, =CARD_GOBLIN_ATTACK_FORCE
    cmp	r1, r0
    beq	.L_skip
    ldr	r0, =CARD_TOON_GOBLIN_ATTACK_FORCE
    cmp	r1, r0
    beq	.L_skip
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r0, =CARD_GOBLIN_ELITE_ATTACK_FORCE
    cmp	r1, r0
    beq	.L_skip
    add	r0, #3
    cmp	r1, r0
    bne	.L_skip_3
.L_skip:
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #14
    bl	ClearCardFlag
.L_skip_3:
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #12
    bl	ClearCardFlag
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #13
    bl	ClearCardFlag
    ldr	r1, =UnkRam_020214E0
    movs	r2, #145
    lsl	r2, r2, #4
    add	r1, r1, r2
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
