.file "effectNegateAttackLp.S"
.thumb
EffectNegateAttackLp:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r4, r0, #0
    ldr	r0, =PlayerDuelData
    mov	r9, r0
    ldrh	r2, [r4, #4]
    movs	r7, #127
    add	r0, r7, #0
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r6, #128
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	r8, r2
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    mov	r0, r9
    add	r3, r1, r0
    ldr	r0, [r3, #48]
    lsl	r2, r0, #12
    lsr	r1, r2, #24
    add	r0, r7, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    add	r0, r1, #0
    add	r1, r6, #0
    and	r1, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldrb	r2, [r4, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    movs	r5, #1
    sub	r0, r5, r0
    cmp	r1, r0
    beq	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    add	r0, r3, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_4
    b	.L_skip_2
.L_skip_4:
    ldrh	r0, [r4, #4]
    bl	F_080666B8
    add	r0, r5, #0
    ldrb	r1, [r4, #0]
    and	r0, r1
    movs	r2, #102
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r2, =0x00008066
.L_skip_5:
    ldrh	r1, [r4, #4]
    add	r0, r2, #0
    movs	r2, #0
    bl	DrawDialogueNumber
    ldr	r3, =card_number_to_id
    ldrh	r2, [r4, #4]
    add	r0, r7, #0
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_BLACK_LUSTER_SOLDIER_ENVOY_OF_THE_BEGINNING
    cmp	r1, r0
    beq	.L_skip_6
    ldr	r0, =CARD_ELEMENT_DRAGON
    cmp	r1, r0
    bne	.L_skip_7
.L_skip_6:
    add	r0, r5, #0
    ldrb	r1, [r4, #0]
    and	r0, r1
    movs	r2, #60
    cmp	r0, #0
    beq	.L_skip_8
    ldr	r2, =0x0000803C
.L_skip_8:
    ldrh	r1, [r4, #4]
    add	r0, r2, #0
    movs	r2, #19
    bl	DrawDialogueNumber
.L_skip_7:
    ldr	r3, =card_number_to_id
    ldr	r2, =PlayerDuelData
    mov	ip, r2
    ldrh	r0, [r4, #0]
    lsl	r2, r0, #23
    lsr	r1, r2, #24
    movs	r5, #127
    add	r0, r5, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r6, #128
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r7
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_MAGIC_CYLINDER
    cmp	r1, r0
    beq	.L_skip_9
    ldr	r0, =CARD_DRAINING_SHIELD
    cmp	r1, r0
    beq	.L_skip_10
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    ldrb	r2, [r4, #0]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    ldrh	r3, [r4, #4]
    add	r1, r5, #0
    and	r1, r3
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    add	r1, r6, #0
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    mul	r1, r7
    add	r2, r2, r1
    mov	r1, ip
    add	r1, #40
    add	r2, r2, r1
    ldr	r1, [r2, #0]
    bl	F_0801ABF0
    b	.L_skip_2
.L_skip_10:
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r3, [r4, #4]
    add	r1, r5, #0
    and	r1, r3
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    add	r1, r6, #0
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    mul	r1, r7
    add	r2, r2, r1
    mov	r1, ip
    add	r1, #40
    add	r2, r2, r1
    ldr	r1, [r2, #0]
    bl	F_0801AD6C
.L_skip_2:
    movs	r0, #0
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
