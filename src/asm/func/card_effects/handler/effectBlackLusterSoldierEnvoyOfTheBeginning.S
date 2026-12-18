.file "effectBlackLusterSoldierEnvoyOfTheBeginning.S"
.thumb
EffectBlackLusterSoldierEnvoyOfTheBeginning:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r5, r0, #0
    movs	r0, #15
    ldrb	r1, [r5, #8]
    and	r0, r1
    cmp	r0, #1
    bne	.L_skip
    ldr	r2, =PlayerDuelData
    mov	r8, r2
    ldrb	r2, [r5, #9]
    movs	r6, #127
    add	r0, r6, #0
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    mov	ip, r0
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r8
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r6, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrb	r1, [r5, #9]
    ldrh	r2, [r5, #0]
    lsl	r4, r2, #23
    lsr	r3, r4, #24
    add	r2, r6, #0
    and	r2, r3
    lsl	r3, r2, #2
    add	r3, r3, r2
    lsl	r3, r3, #4
    lsr	r4, r4, #24
    mov	r2, ip
    and	r2, r4
    lsl	r2, r2, #16
    lsr	r2, r2, #23
    mul	r2, r7
    add	r3, r3, r2
    add	r3, r8
    ldrh	r3, [r3, #36]
    lsl	r2, r3, #17
    lsr	r2, r2, #17
    bl	F_08018544
.L_skip:
    movs	r4, #1
    add	r0, r4, #0
    ldrb	r1, [r5, #0]
    and	r0, r1
    movs	r2, #60
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r2, =0x0000803C
.L_skip_2:
    ldrh	r0, [r5, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    add	r0, r2, #0
    movs	r2, #14
    bl	DrawDialogueNumber
    add	r0, r4, #0
    ldrb	r1, [r5, #0]
    and	r0, r1
    movs	r2, #60
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r2, =0x0000803C
.L_skip_3:
    ldrh	r5, [r5, #0]
    lsl	r1, r5, #23
    lsr	r1, r1, #24
    add	r0, r2, #0
    movs	r2, #19
    bl	DrawDialogueNumber
    movs	r0, #0
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
