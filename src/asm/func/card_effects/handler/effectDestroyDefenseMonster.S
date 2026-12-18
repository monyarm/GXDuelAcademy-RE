.file "effectDestroyDefenseMonster.S"
.thumb
EffectDestroyDefenseMonster:
    push	{r4, r5, r6, r7, lr}
    add	r5, r0, #0
    ldr	r0, =PlayerDuelData
    mov	ip, r0
    ldrh	r0, [r5, #0]
    lsl	r6, r0, #23
    lsr	r1, r6, #24
    movs	r3, #127
    add	r0, r3, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r6, #24
    movs	r7, #128
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r4
    add	r1, r1, r0
    add	r1, ip
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r3, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldrh	r2, [r5, #6]
    add	r0, r3, #0
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r4
    add	r1, r1, r0
    mov	r0, ip
    add	r3, r1, r0
    ldr	r2, [r3, #48]
    lsl	r2, r2, #12
    lsr	r2, r2, #24
    ldrb	r0, [r5, #0]
    lsl	r4, r0, #31
    lsr	r0, r4, #31
    movs	r1, #1
    eor	r0, r1
    lsl	r0, r0, #7
    and	r0, r7
    cmp	r2, r0
    bne	.L_skip
    add	r0, r3, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    cmp	r0, #0
    bge	.L_skip
    lsr	r0, r4, #31
    ldrh	r1, [r5, #6]
    lsr	r2, r6, #24
    bl	F_080184C0
.L_skip:
    movs	r0, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
