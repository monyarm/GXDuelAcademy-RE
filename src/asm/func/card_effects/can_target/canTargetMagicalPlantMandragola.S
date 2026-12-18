.file "canTargetMagicalPlantMandragola.S"
.thumb
CanTargetMagicalPlantMandragola:
    push	{r4, r5, r6, lr}
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    add	r5, r4, #0
    cmp	r4, #255
    beq	.L_skip_6
    movs	r6, #127
    add	r2, r4, #0
    and	r2, r6
    add	r0, r2, #0
    sub	r0, #100
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #26
    bls	.L_skip_6
    ldr	r3, =PlayerDuelData
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_6
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r1, r6, #0
    and	r1, r0
    cmp	r1, #0
    beq	.L_skip_7
    cmp	r1, #5
    bne	.L_skip_6
.L_skip_7:
    add	r0, r5, #0
    bl	F_0800F8EC
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return_3
    .ltorg
.L_skip_6:
    movs	r0, #0
.L_return_3:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
