.file "effectDesertSunlight.S"
.thumb
EffectDesertSunlight:
    push	{r4, r5, r6, r7, lr}
    add	r6, r0, #0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_23
    movs	r5, #0
    ldr	r7, =PlayerDuelData
.L_loop:
    ldrb	r2, [r6, #0]
    lsl	r4, r2, #31
    lsr	r1, r4, #31
    movs	r0, #11
    mul	r0, r1
    add	r0, r5, r0
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_24
    movs	r1, #127
    and	r1, r3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r3, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r7
    add	r0, #51
    ldrb	r1, [r0, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_25
    lsl	r0, r1, #26
    cmp	r0, #0
    blt	.L_skip_24
    lsr	r0, r4, #31
    add	r1, r3, #0
    movs	r2, #0
    movs	r3, #0
    bl	F_0801A36C
    b	.L_skip_24
    .ltorg
.L_skip_25:
    lsl	r0, r1, #26
    cmp	r0, #0
    bge	.L_skip_26
    lsr	r0, r4, #31
    add	r1, r3, #0
    movs	r2, #1
    bl	F_0801A2BC
    b	.L_skip_24
.L_skip_26:
    lsr	r0, r4, #31
    add	r1, r3, #0
    movs	r2, #1
    movs	r3, #1
    bl	F_0801A36C
.L_skip_24:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop
.L_skip_23:
    movs	r0, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
