.file "_F_0806E22C.S"
.thumb
F_0806E22C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    mov	sl, r0
    lsl	r1, r1, #16
    movs	r2, #1
    neg	r2, r2
    movs	r3, #0
    movs	r4, #0
    ldr	r0, =ai_group_dragon_cannon_materials
    mov	r8, r0
    mov	ip, r8
    lsr	r1, r1, #15
    ldr	r6, =card_number_to_id
    add	r1, r1, r6
    ldrh	r1, [r1, #0]
    add	r5, r2, #0
.L_loop:
    ldrh	r7, [r0, #0]
    cmp	r7, r1
    bne	.L_skip
    add	r2, r4, #0
.L_skip:
    add	r0, #8
    add	r4, #1
    cmp	r4, #3
    bhi	.L_skip_2
    cmp	r2, r5
    beq	.L_loop
.L_skip_2:
    movs	r0, #1
    neg	r0, r0
    cmp	r2, r0
    beq	.L_skip_3
    lsl	r0, r2, #3
    mov	r2, ip
    add	r1, r0, r2
    ldrh	r1, [r1, #6]
    mov	r9, r0
    cmp	r1, #0
    bne	.L_skip_4
    movs	r3, #4
.L_skip_4:
    movs	r4, #0
    ldr	r6, =PlayerDuelData
    mov	ip, r6
    movs	r0, #11
    mov	r1, sl
    mul	r1, r0
    ldr	r0, =TargetSelect - PlayerDuelData
    add	r0, ip
    add	r5, r1, r0
.L_loop_2:
    ldrb	r2, [r5, #0]
    cmp	r2, #255
    beq	.L_skip_5
    movs	r1, #127
    and	r1, r2
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_5
    ldr	r6, =card_number_to_id
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, ip
    ldrh	r0, [r0, #36]
    lsl	r2, r0, #17
    lsr	r0, r2, #16
    add	r0, r0, r6
    mov	r1, r9
    add	r1, r8
    ldrh	r0, [r0, #0]
    ldrh	r7, [r1, #2]
    cmp	r0, r7
    bne	.L_skip_6
    movs	r0, #1
    orr	r3, r0
.L_skip_6:
    lsr	r0, r2, #16
    add	r0, r0, r6
    ldrh	r0, [r0, #0]
    ldrh	r6, [r1, #4]
    cmp	r0, r6
    bne	.L_skip_7
    movs	r0, #2
    orr	r3, r0
    lsl	r0, r3, #16
    lsr	r3, r0, #16
.L_skip_7:
    lsr	r0, r2, #16
    ldr	r7, =card_number_to_id
    add	r0, r0, r7
    ldrh	r0, [r0, #0]
    ldrh	r1, [r1, #6]
    cmp	r0, r1
    bne	.L_skip_5
    movs	r0, #4
    orr	r3, r0
    lsl	r0, r3, #16
    lsr	r3, r0, #16
.L_skip_5:
    add	r5, #1
    add	r4, #1
    cmp	r4, #9
    ble	.L_loop_2
    cmp	r3, #7
    beq	.L_skip_8
.L_skip_3:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    movs	r0, #1
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
