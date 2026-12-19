.file "_F_08011270.S"
.thumb
F_08011270:
    push	{r4, r5, lr}
    sub	sp, #8
    movs	r3, #0
    ldr	r4, =PlayerDuelData
    ldr	r0, =UnkRam_0202786A - PlayerDuelData
    add	r5, r4, r0
.L_loop:
    movs	r0, #11
    mul	r0, r3
    add	r0, r0, r5
    ldrb	r2, [r0, #0]
    cmp	r2, #255
    beq	.L_skip
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_2
.L_skip:
    add	r3, #1
    cmp	r3, #1
    ble	.L_loop
    ldr	r0, =CARD_MAIDEN_OF_THE_AQUA
    movs	r1, #14
    str	r1, [sp, #0]
    movs	r1, #0
    str	r1, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    cmp	r0, #0
    bne	.L_skip_3
    movs	r0, #0
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r0, =card_number_to_id
    ldrh	r1, [r1, #36]
    lsl	r1, r1, #17
    lsr	r1, r1, #16
    add	r1, r1, r0
    ldrh	r0, [r1, #0]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, =0x000010F4
.L_skip_4:
    add	sp, #8
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
