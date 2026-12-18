.file "conditionMokeyMokeyKing.S"
.thumb
ConditionMokeyMokeyKing:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r4, r0, #0
    bl	ConditionCanActivate
    cmp	r0, #0
    beq	.L_skip
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    bne	.L_skip_2
    b	.L_skip
.L_loop:
    movs	r0, #1
    b	.L_return
.L_skip_2:
    movs	r3, #0
    ldr	r1, =PlayerDuelData
    ldrb	r4, [r4, #0]
    lsl	r2, r4, #31
    lsr	r0, r2, #31
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r5
    add	r0, r0, r1
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    add	r6, r1, #0
    cmp	r3, r0
    bge	.L_skip
    mov	r8, r6
    add	r4, r2, #0
    ldr	r0, =0x00002924
    add	r0, r0, r6
    mov	ip, r0
    ldr	r7, =card_number_to_id
.L_loop_2:
    lsr	r0, r4, #31
    mul	r0, r5
    add	r0, r3, r0
    add	r0, ip
    ldrb	r2, [r0, #0]
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    add	r1, r2, #0
    mul	r1, r5
    add	r0, r0, r1
    add	r0, r8
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r0, r7
    ldr	r1, =CARD_MOKEY_MOKEY
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    beq	.L_loop
    add	r3, #1
    lsr	r0, r4, #31
    mul	r0, r5
    add	r0, r0, r6
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r3, r0
    blt	.L_loop_2
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
