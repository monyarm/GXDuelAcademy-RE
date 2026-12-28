.file "resolveAfterDamageCalculation.S"
.thumb
ResolveAfterDamageCalculation:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    add	r7, r0, #0
    ldr	r1, =BattleState
    movs	r0, #8
    ldrb	r2, [r1, #0]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    movs	r3, #1
    mov	r9, r3
    lsl	r0, r7, #1
    add	r0, r0, r7
    lsl	r0, r0, #3
    add	r0, r0, r1
    ldrb	r0, [r0, #17]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #3
    bne	.L_skip_3
    ldr	r0, =CARD_ORD_5301
    mov	r2, r9
    lsl	r2, r7
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #14
    str	r1, [sp, #0]
    movs	r1, #0
    str	r1, [sp, #4]
    movs	r1, #255
    bl	CountCardInZones
    cmp	r0, #0
    ble	.L_skip_3
    movs	r0, #0
    mov	r9, r0
.L_skip_3:
    ldr	r2, =Duelist
    mov	ip, r2
    ldr	r3, =BattleState
    ldrh	r0, [r3, #2]
    lsl	r5, r0, #19
    lsr	r1, r5, #24
    movs	r6, #127
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #24
    movs	r0, #128
    mov	r8, r0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r4, =DUELIST_SIZE
    mul	r0, r4
    add	r1, r1, r0
    add	r1, ip
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r1, r6, #0
    and	r1, r0
    mov	sl, r3
    cmp	r1, #0
    beq	.L_skip_4
    ldr	r3, =card_number_to_id
    add	r1, r2, #0
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    mov	r0, r8
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r4
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_ORD_4769
    cmp	r1, r0
    beq	.L_skip_5
    ldr	r0, =CARD_SLATE_WARRIOR
    cmp	r1, r0
    bne	.L_skip_6
.L_skip_5:
    movs	r2, #0
    mov	r9, r2
.L_skip_6:
    mov	r0, sl
    ldr	r2, [r0, #0]
    lsl	r2, r2, #11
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
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r3, [r0, #0]
    ldr	r0, =CARD_HARPIE_LADY_2
    cmp	r3, r0
    beq	.L_skip_7
    add	r0, #129
    cmp	r3, r0
    bne	.L_skip_4
.L_skip_7:
    movs	r2, #0
    mov	r9, r2
.L_skip_4:
    mov	r3, r9
    cmp	r3, #0
    beq	.L_skip_2
    movs	r1, #1
    sub	r0, r1, r7
    and	r0, r1
    lsl	r0, r0, #31
    mov	r2, sl
    ldrh	r2, [r2, #2]
    lsl	r1, r2, #19
    lsr	r1, r1, #24
    movs	r2, #179
    lsl	r2, r2, #21
    orr	r1, r2
    orr	r0, r1
    movs	r1, #0
    bl	TryTriggerCardEffect
.L_skip_2:
    movs	r0, #1
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
