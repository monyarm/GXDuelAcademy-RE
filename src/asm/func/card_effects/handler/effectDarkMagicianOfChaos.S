.file "effectDarkMagicianOfChaos.S"
.thumb
EffectDarkMagicianOfChaos:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r4, r0, #0
    movs	r5, #15
    ldrb	r0, [r4, #8]
    and	r5, r0
    cmp	r5, #1
    bne	.L_skip_6
    ldr	r0, =PlayerDuelData
    mov	r8, r0
    ldrb	r2, [r4, #9]
    movs	r0, #127
    mov	ip, r0
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r6, #128
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r8
    ldr	r2, [r1, #48]
    lsl	r2, r2, #12
    lsr	r2, r2, #24
    ldrb	r0, [r4, #0]
    lsl	r3, r0, #31
    lsr	r0, r3, #31
    and	r5, r0
    lsl	r0, r5, #7
    and	r0, r6
    movs	r1, #13
    orr	r0, r1
    cmp	r2, r0
    bne	.L_skip_6
    lsr	r0, r3, #31
    ldrb	r1, [r4, #9]
    ldrh	r4, [r4, #0]
    lsl	r4, r4, #23
    lsr	r3, r4, #24
    mov	r2, ip
    and	r2, r3
    lsl	r3, r2, #2
    add	r3, r3, r2
    lsl	r3, r3, #4
    lsr	r4, r4, #24
    add	r2, r6, #0
    and	r2, r4
    lsl	r2, r2, #16
    lsr	r2, r2, #23
    mul	r2, r7
    add	r3, r3, r2
    add	r3, r8
    ldrh	r3, [r3, #36]
    lsl	r2, r3, #17
    lsr	r2, r2, #17
    bl	F_08018570
.L_skip_6:
    movs	r0, #0
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
