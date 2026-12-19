.file "effectSecretBarrel.S"
.thumb
EffectSecretBarrel:
    push	{r4, r5, r6, r7, lr}
    add	r3, r0, #0
    movs	r5, #0
    movs	r0, #8
    ldrb	r1, [r3, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r1, #0
    ldr	r0, =PlayerDuelData
    mov	ip, r0
    ldrb	r3, [r3, #0]
    lsl	r2, r3, #31
    ldr	r7, =TargetSelect - PlayerDuelData
    add	r7, ip
    movs	r6, #1
    movs	r4, #11
.L_loop:
    lsr	r0, r2, #31
    sub	r0, r6, r0
    mul	r0, r4
    add	r0, r1, r0
    add	r0, r0, r7
    ldrb	r0, [r0, #0]
    cmp	r0, #255
    beq	.L_skip_2
    add	r5, #1
.L_skip_2:
    add	r1, #1
    cmp	r1, #10
    ble	.L_loop
    lsl	r3, r3, #31
    lsr	r1, r3, #31
    movs	r0, #1
    sub	r1, r0, r1
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r2, r1
    add	r2, ip
    ldrb	r1, [r2, #27]
    lsr	r4, r1, #7
    movs	r1, #63
    ldrb	r2, [r2, #28]
    and	r1, r2
    lsl	r1, r1, #1
    orr	r1, r4
    add	r5, r5, r1
    lsr	r3, r3, #31
    sub	r0, r0, r3
    movs	r1, #200
    mul	r1, r5
    bl	F_0801ABF0
.L_skip:
    movs	r0, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
