.file "_F_0801B3BC.S"
.thumb
F_0801B3BC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r0, =UnkRam_020214E0
    ldr	r1, =UnkRam_02021DED - UnkRam_020214E0
    add	r4, r0, r1
    ldrb	r2, [r4, #0]
    lsl	r1, r2, #25
    mov	r8, r0
    cmp	r1, #0
    bne	.L_skip
    movs	r0, #17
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
    ldr	r3, =PlayerDuelData
    mov	ip, r3
    mov	r5, r8
    ldrh	r1, [r5, #2]
    movs	r4, #127
    add	r0, r4, #0
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r6, #128
    add	r0, r6, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r7
    add	r2, r2, r0
    add	r2, ip
    ldr	r3, =0x00000FFF
    add	r1, r3, #0
    ldrh	r0, [r5, #4]
    and	r1, r0
    lsl	r1, r1, #5
    ldr	r0, [r2, #52]
    ldr	r5, =0xFFFE001F
    and	r0, r5
    orr	r0, r1
    str	r0, [r2, #52]
    mov	r1, r8
    ldrh	r2, [r1, #4]
    add	r0, r4, #0
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r1, ip
    mov	r2, r8
    ldrh	r2, [r2, #2]
    and	r3, r2
    lsl	r3, r3, #5
    ldr	r0, [r1, #52]
    and	r0, r5
    orr	r0, r3
    str	r0, [r1, #52]
    mov	r5, r8
    ldrh	r3, [r5, #2]
    and	r4, r3
    add	r0, r4, #0
    sub	r0, #100
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #26
    bls	.L_skip_2
    ldr	r2, =card_number_to_id
    lsl	r1, r4, #2
    add	r1, r1, r4
    lsl	r1, r1, #4
    add	r0, r6, #0
    and	r0, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r1, ip
    ldrh	r3, [r1, #36]
    lsl	r0, r3, #17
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
    add	r0, r6, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    add	r1, r0, #0
    mul	r1, r7
    add	r1, ip
    ldr	r5, =0x00002AF0
    add	r1, r1, r5
    movs	r0, #4
    ldrb	r2, [r1, #0]
    orr	r0, r2
    b	.L_skip_5
    .ltorg
.L_skip_4:
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    add	r1, r0, #0
    mul	r1, r7
    add	r1, ip
    ldr	r3, =0x00002AF0
    add	r1, r1, r3
    movs	r0, #16
    ldrb	r5, [r1, #0]
    orr	r0, r5
.L_skip_5:
    strb	r0, [r1, #0]
.L_skip_2:
    movs	r1, #145
    lsl	r1, r1, #4
    add	r1, r8
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
