.file "effectArchlordZerato.S"
.thumb
EffectArchlordZerato:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    add	r7, r0, #0
    str	r1, [sp, #0]
    movs	r0, #8
    ldrb	r1, [r7, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =PlayerDuelData
    mov	ip, r0
    ldrb	r1, [r7, #0]
    lsl	r4, r1, #31
    lsr	r0, r4, #31
    movs	r6, #11
    mul	r0, r6
    ldr	r5, =UnkRam_0202786A - PlayerDuelData
    add	r5, ip
    add	r0, r0, r5
    ldrb	r0, [r0, #0]
    cmp	r0, #255
    beq	.L_skip
    lsr	r0, r4, #31
    add	r1, r0, #0
    mul	r1, r6
    add	r1, r1, r5
    movs	r0, #127
    mov	r9, r0
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r0, r4, #31
    add	r2, r0, #0
    mul	r2, r6
    add	r2, r2, r5
    movs	r0, #128
    mov	r8, r0
    ldrb	r2, [r2, #0]
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r3
    add	r1, r1, r0
    add	r1, ip
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip
    ldr	r1, =card_number_to_id
    mov	sl, r1
    lsr	r0, r4, #31
    add	r1, r0, #0
    mul	r1, r6
    add	r1, r1, r5
    mov	r0, r9
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    lsr	r0, r4, #31
    add	r1, r0, #0
    mul	r1, r6
    add	r1, r1, r5
    mov	r0, r8
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r3
    add	r2, r2, r0
    add	r2, ip
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldr	r1, =CARD_THE_SANCTUARY_IN_THE_SKY
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip
    add	r0, r7, #0
    ldr	r1, [sp, #0]
    bl	EffectRaigeki
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_skip_2:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
