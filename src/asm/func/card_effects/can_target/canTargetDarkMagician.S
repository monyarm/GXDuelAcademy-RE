.file "canTargetDarkMagician.S"
.thumb
CanTargetDarkMagician:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r4, r0, #0
    lsl	r1, r1, #16
    lsr	r5, r1, #16
    ldr	r2, =PlayerDuelData
    movs	r6, #127
    add	r0, r5, #0
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    mov	sl, r0
    add	r0, r5, #0
    mov	r3, sl
    and	r0, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    mov	r8, r7
    mov	r3, r8
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r2
    mov	ip, r1
    ldr	r0, [r1, #48]
    lsl	r3, r0, #12
    lsr	r1, r3, #24
    mov	r0, sl
    and	r0, r1
    lsl	r0, r0, #16
    ldrb	r7, [r4, #0]
    lsl	r1, r7, #31
    lsr	r0, r0, #23
    lsr	r1, r1, #31
    mov	r9, r2
    cmp	r0, r1
    bne	.L_skip
    lsr	r1, r3, #24
    add	r0, r6, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r3, =card_number_to_id
    ldrh	r4, [r4, #0]
    lsl	r2, r4, #23
    lsr	r1, r2, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    mov	r0, sl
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
    ldr	r1, =CARD_KNIGHT_S_TITLE
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_2
    mov	r0, ip
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip
.L_skip_2:
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r2, [r0, #0]
    ldr	r0, =CARD_DARK_MAGICIAN
    cmp	r2, r0
    beq	.L_skip_3
    ldr	r0, =CARD_ORD_5165
    cmp	r2, r0
    bne	.L_skip
.L_skip_3:
    lsl	r2, r4, #23
    lsr	r2, r2, #24
    add	r0, r5, #0
    movs	r1, #3
    bl	F_08010814
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
