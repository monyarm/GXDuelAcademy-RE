.file "_F_08015A90.S"
.thumb
F_08015A90:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #8
    add	r4, r0, #0
    movs	r2, #128
    add	r3, r4, #0
    and	r3, r2
    asr	r3, r3, #7
    ldr	r7, =PlayerDuelData
    movs	r1, #127
    and	r1, r4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    ldr	r6, =PLAYER_DUEL_DATA_SIZE
    add	r1, r3, #0
    mul	r1, r6
    add	r0, r0, r1
    add	r0, r0, r7
    ldr	r0, [r0, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r2, r0
    lsl	r2, r2, #16
    lsr	r5, r2, #23
    mov	r8, r5
    add	r0, r4, #0
    movs	r1, #8
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip
    add	r0, r4, #0
    movs	r1, #9
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip
    add	r0, r5, #0
    mul	r0, r6
    add	r0, r0, r7
    ldr	r1, =0x00002AA4
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    cmp	r0, #0
    blt	.L_skip
    ldr	r1, =0x00001103
    add	r0, r4, #0
    movs	r2, #1
    movs	r3, #8
    bl	F_0801231C
    cmp	r0, #0
    bne	.L_skip
    ldr	r1, =0x00001243
    add	r0, r4, #0
    movs	r2, #1
    movs	r3, #8
    bl	F_0801231C
    cmp	r0, #0
    bne	.L_skip
    ldr	r1, =0x000014B2
    add	r0, r4, #0
    movs	r2, #1
    movs	r3, #8
    bl	F_0801231C
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =CARD_THOUSAND_EYES_RESTRICT
    movs	r1, #14
    str	r1, [sp, #0]
    movs	r5, #1
    str	r5, [sp, #4]
    add	r1, r4, #0
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    cmp	r0, #0
    bne	.L_skip
    mov	r1, r8
    sub	r0, r5, r1
    ldr	r1, =0x0000165E
    movs	r2, #255
    bl	F_08010C78
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #1
    b	.L_skip_2
    .ltorg
.L_skip:
    movs	r0, #0
.L_skip_2:
    add	sp, #8
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
