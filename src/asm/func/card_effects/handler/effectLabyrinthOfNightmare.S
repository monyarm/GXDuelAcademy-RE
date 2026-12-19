.file "effectLabyrinthOfNightmare.S"
.thumb
EffectLabyrinthOfNightmare:
    push	{r4, r5, r6, r7, lr}
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #30
    ldrb	r2, [r5, #1]
    and	r0, r2
    cmp	r0, #12
    bne	.L_skip
    ldr	r2, =PlayerDuelData
    ldr	r1, =UnkRam_0202787E - PlayerDuelData
    add	r0, r2, r1
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    movs	r4, #0
    add	r6, r2, #0
    movs	r0, #11
    add	r7, r1, #0
    mul	r7, r0
.L_loop:
    add	r0, r4, r7
    ldr	r2, =0x00005610
    add	r1, r6, r2
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_2
    movs	r1, #127
    and	r1, r3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r3, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r6
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_2
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    add	r1, r3, #0
    movs	r2, #0
    movs	r3, #0
    bl	F_0801A36C
.L_skip_2:
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop
.L_skip:
    movs	r0, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
