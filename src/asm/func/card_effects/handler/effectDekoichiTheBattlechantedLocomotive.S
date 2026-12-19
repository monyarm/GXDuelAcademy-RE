.file "effectDekoichiTheBattlechantedLocomotive.S"
.thumb
EffectDekoichiTheBattlechantedLocomotive:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r4, r0, #0
    movs	r5, #1
    movs	r0, #8
    ldrb	r1, [r4, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r3, #0
    ldrb	r0, [r4, #0]
    mov	ip, r0
    ldr	r6, =PlayerDuelData
    mov	r1, ip
    lsl	r7, r1, #31
    ldr	r0, =TargetSelect - PlayerDuelData
    add	r0, r0, r6
    mov	r9, r0
    ldr	r1, =card_number_to_id
    mov	r8, r1
.L_loop:
    lsr	r1, r7, #31
    movs	r0, #11
    mul	r0, r1
    add	r0, r3, r0
    add	r0, r9
    ldrb	r2, [r0, #0]
    cmp	r2, #255
    beq	.L_skip_2
    ldrh	r1, [r4, #0]
    lsl	r0, r1, #23
    lsr	r0, r0, #24
    cmp	r2, r0
    beq	.L_skip_2
    movs	r1, #127
    and	r1, r2
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r2, r0, r6
    ldrh	r1, [r2, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r8
    ldr	r1, =CARD_BOKOICHI_THE_FREIGHTENING_CAR
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_2
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_2
    add	r5, #1
.L_skip_2:
    add	r3, #1
    cmp	r3, #4
    ble	.L_loop
    mov	r1, ip
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    add	r1, r5, #0
    bl	F_0801B28C
.L_skip:
    movs	r0, #0
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
