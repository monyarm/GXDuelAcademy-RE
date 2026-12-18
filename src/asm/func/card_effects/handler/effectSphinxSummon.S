.file "effectSphinxSummon.S"
.thumb
EffectSphinxSummon:
    push	{r4, r5, r6, r7, lr}
    add	r5, r0, #0
    ldr	r4, =card_number_to_id
    ldr	r0, =PlayerDuelData
    mov	ip, r0
    ldrh	r1, [r5, #0]
    lsl	r2, r1, #23
    lsr	r1, r2, #24
    movs	r6, #127
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r7, #128
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r3
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_ANDRO_SPHINX
    cmp	r1, r0
    beq	.L_skip
    add	r0, #1
    cmp	r1, r0
    beq	.L_skip_2
    b	.L_skip_3
    .ltorg
.L_skip:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r4, #1
    sub	r4, r4, r0
    ldrh	r2, [r5, #6]
    add	r0, r6, #0
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r3
    add	r1, r1, r0
    mov	r0, ip
    add	r0, #40
    add	r1, r1, r0
    ldr	r0, [r1, #0]
    bl	F_080E22EC
    add	r1, r0, #0
    add	r0, r4, #0
    bl	F_0801ABF0
    b	.L_skip_3
.L_skip_2:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r4, #1
    sub	r4, r4, r0
    ldrh	r2, [r5, #6]
    add	r0, r6, #0
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r3
    add	r1, r1, r0
    mov	r0, ip
    add	r0, #44
    add	r1, r1, r0
    ldr	r0, [r1, #0]
    bl	F_080E22EC
    add	r1, r0, #0
    add	r0, r4, #0
    bl	F_0801ABF0
.L_skip_3:
    movs	r0, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
