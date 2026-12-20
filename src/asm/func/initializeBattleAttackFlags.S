.file "initializeBattleAttackFlags.S"
.thumb
InitializeBattleAttackFlags:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r0, =UnkRam_020214E0
    ldrh	r0, [r0, #0]
    lsr	r7, r0, #15
    movs	r5, #0
    ldr	r6, =Duelist
    ldr	r0, =card_number_to_id
    mov	r8, r0
.L_loop:
    movs	r0, #11
    mul	r0, r7
    add	r0, r5, r0
    ldr	r2, =TargetSelect - Duelist
    add	r1, r6, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip
    add	r0, r4, #0
    movs	r1, #11
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    add	r0, r4, #0
    movs	r1, #11
    bl	ClearCardFlagAt
    add	r0, r4, #0
    movs	r1, #11
    bl	SetCardFlagAt
.L_skip_2:
    add	r0, r4, #0
    movs	r1, #22
    bl	ClearCardFlagAt
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #7
    ldr	r0, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r6
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r8
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_MERMAID_KNIGHT
    cmp	r1, r0
    beq	.L_skip_3
    cmp	r1, r0
    bgt	.L_skip_4
    ldr	r0, =CARD_HAYABUSA_KNIGHT
    cmp	r1, r0
    beq	.L_skip_3
    ldr	r0, =CARD_MATAZA_THE_ZAPPER
    cmp	r1, r0
    beq	.L_skip_3
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldr	r0, =CARD_MASTER_MONK
    cmp	r1, r0
    beq	.L_skip_3
    add	r0, #67
    cmp	r1, r0
    bne	.L_skip
.L_skip_3:
    add	r0, r4, #0
    movs	r1, #14
    bl	SetCardFlagAt
.L_skip:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop
    ldr	r1, =UnkRam_020214E0
    movs	r0, #145
    lsl	r0, r0, #4
    add	r1, r1, r0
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
