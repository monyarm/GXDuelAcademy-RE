.file "_F_080197A8.S"
.thumb
F_080197A8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    ldr	r3, =card_number_to_id
    ldr	r6, =PlayerDuelData
    movs	r1, #127
    and	r1, r0
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    movs	r1, #128
    and	r1, r0
    asr	r1, r1, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r4, r2, r6
    ldrh	r1, [r4, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_GROUND_COLLAPSE
    cmp	r1, r0
    beq	.L_skip
    ldr	r0, =CARD_OJAMA_KING
    cmp	r1, r0
    bne	.L_return
.L_skip:
    add	r1, r4, #0
    add	r1, #62
    ldrb	r3, [r1, #0]
    lsl	r0, r3, #28
    movs	r5, #0
    cmp	r0, #0
    beq	.L_return
    mov	r8, r6
    movs	r0, #128
    mov	r9, r0
    add	r7, r4, #0
    add	r6, r1, #0
    add	r4, r2, #0
.L_loop:
    mov	r0, r8
    add	r0, #64
    add	r0, r4, r0
    ldrh	r0, [r0, #0]
    lsr	r1, r0, #8
    lsl	r0, r0, #24
    lsr	r2, r0, #24
    cmp	r1, #3
    bne	.L_skip_2
    ldr	r0, [r7, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    mov	r1, r9
    and	r1, r0
    movs	r0, #35
    cmp	r1, #0
    beq	.L_skip_3
    ldr	r0, =0x00008023
.L_skip_3:
    add	r1, r2, #0
    movs	r2, #0
    bl	DrawDialogueNumber
.L_skip_2:
    add	r4, #2
    add	r5, #1
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    cmp	r5, r0
    blt	.L_loop
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
