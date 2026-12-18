.file "effectWitchDoctorOfChaos.S"
.thumb
EffectWitchDoctorOfChaos:
    push	{r4, r5, lr}
    add	r4, r0, #0
    movs	r0, #15
    ldrb	r1, [r4, #8]
    and	r0, r1
    cmp	r0, #1
    bne	.L_skip
    ldrb	r1, [r4, #9]
    add	r0, r4, #0
    bl	CanTargetWitchDoctorOfChaos
    cmp	r0, #0
    beq	.L_skip
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrb	r1, [r4, #9]
    ldr	r5, =PlayerDuelData
    ldrh	r4, [r4, #0]
    lsl	r4, r4, #23
    lsr	r3, r4, #24
    movs	r2, #127
    and	r2, r3
    lsl	r3, r2, #2
    add	r3, r3, r2
    lsl	r3, r3, #4
    lsr	r4, r4, #24
    movs	r2, #128
    and	r2, r4
    lsl	r2, r2, #16
    lsr	r2, r2, #23
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mul	r2, r4
    add	r3, r3, r2
    add	r3, r3, r5
    ldrh	r3, [r3, #36]
    lsl	r2, r3, #17
    lsr	r2, r2, #17
    bl	F_08018544
.L_skip:
    movs	r0, #0
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
