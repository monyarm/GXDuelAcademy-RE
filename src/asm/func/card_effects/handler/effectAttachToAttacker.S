.file "effectAttachToAttacker.S"
.thumb
EffectAttachToAttacker:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r6, r0, #0
    ldr	r0, =PlayerDuelData
    mov	sl, r0
    ldrh	r1, [r6, #0]
    lsl	r4, r1, #23
    lsr	r1, r4, #24
    movs	r2, #127
    mov	ip, r2
    mov	r0, ip
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    movs	r0, #128
    mov	r9, r0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	r8, r2
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, sl
    add	r1, #60
    ldrb	r5, [r1, #0]
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    cmp	r5, #255
    beq	.L_skip
    add	r0, r5, #0
    mov	r2, ip
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r5, #0
    mov	r2, r9
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r7, r1, r0
    mov	r0, sl
    add	r2, r7, r0
    ldr	r1, [r2, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    mov	r0, ip
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip
    ldr	r3, =card_number_to_id
    lsr	r1, r4, #24
    mov	r0, ip
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    mov	r0, r9
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, sl
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_BLAST_SPHERE
    cmp	r1, r0
    beq	.L_skip_2
    add	r0, #234
    cmp	r1, r0
    beq	.L_skip_3
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    bl	CleanupCardActions
    ldrh	r0, [r6, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r5, #0
    movs	r1, #65
    bl	SendCardToGraveyard
    bl	ProcessCardActions
    ldrb	r6, [r6, #0]
    lsl	r1, r6, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    mov	r1, sl
    add	r1, #40
    add	r1, r7, r1
    ldr	r1, [r1, #0]
    bl	F_0801ABF0
    b	.L_skip
.L_skip_3:
    ldrb	r6, [r6, #0]
    lsl	r4, r6, #31
    lsr	r4, r4, #31
    mov	r0, sl
    add	r0, #40
    add	r0, r7, r0
    ldr	r0, [r0, #0]
    bl	F_080E22EC
    add	r1, r0, #0
    add	r0, r4, #0
    bl	F_0801AD6C
.L_skip:
    movs	r0, #0
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
