.file "_F_0801B520.S"
.thumb
F_0801B520:
    push	{r4, r5, r6, r7, lr}
    ldr	r0, =UnkRam_020214E0
    ldr	r1, =UnkRam_02021DED - UnkRam_020214E0
    add	r4, r0, r1
    ldrb	r2, [r4, #0]
    lsl	r1, r2, #25
    add	r6, r0, #0
    cmp	r1, #0
    bne	.L_skip
    movs	r0, #18
    movs	r1, #0
    bl	F_0800A37C
    ldrb	r2, [r4, #0]
    lsl	r1, r2, #25
    lsr	r1, r1, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    movs	r0, #128
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #0]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldrh	r4, [r6, #2]
    movs	r3, #127
    and	r3, r4
    add	r0, r3, #0
    sub	r0, #100
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #26
    bls	.L_skip_2
    ldr	r2, =card_number_to_id
    ldr	r5, =PlayerDuelData
    lsl	r1, r3, #2
    add	r1, r1, r3
    lsl	r1, r1, #4
    movs	r3, #128
    add	r0, r3, #0
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r7, [r1, #36]
    lsl	r0, r7, #17
    lsr	r0, r0, #16
    add	r0, r0, r2
    ldrh	r2, [r0, #0]
    ldr	r0, =CARD_BLUE_EYES_WHITE_DRAGON
    cmp	r2, r0
    beq	.L_skip_3
    add	r0, #81
    cmp	r2, r0
    beq	.L_skip_4
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r3, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r1, r5
    ldr	r0, =0x00002AF0
    add	r1, r1, r0
    movs	r0, #4
    b	.L_skip_5
    .ltorg
.L_skip_4:
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r3, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r1, r5
    ldr	r7, =0x00002AF0
    add	r1, r1, r7
    movs	r0, #16
.L_skip_5:
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip_2:
    movs	r7, #145
    lsl	r7, r7, #4
    add	r1, r6, r7
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
