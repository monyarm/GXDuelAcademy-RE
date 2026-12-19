.file "_F_0800FBDC.S"
.thumb
F_0800FBDC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    mov	r8, r0
    add	r7, r1, #0
    lsl	r2, r2, #24
    lsr	r6, r2, #24
    cmp	r7, #0
    bge	.L_skip
    movs	r7, #0
.L_skip:
    ldr	r5, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mov	sl, r0
    mov	r1, r8
    mul	r1, r0
    mov	r9, r1
    add	r4, r1, r5
    ldrh	r2, [r4, #28]
    lsl	r1, r2, #19
    lsr	r0, r1, #25
    cmp	r7, r0
    ble	.L_skip_2
    add	r7, r0, #0
.L_skip_2:
    add	r0, r6, #0
    bl	F_0800F174
    add	r0, r6, #0
    movs	r1, #1
    bl	F_0800E194
    ldrh	r4, [r4, #28]
    lsl	r0, r4, #19
    lsr	r4, r0, #25
    cmp	r4, r7
    ble	.L_skip_3
    mov	ip, r5
    ldr	r0, =0x000028A3
    add	r0, ip
    add	r0, r9
    add	r3, r4, r0
    ldr	r5, =0xFFFFF00F
    mov	r9, r5
.L_loop:
    ldrb	r0, [r3, #0]
    strb	r0, [r3, #1]
    ldrb	r1, [r3, #1]
    movs	r0, #127
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    and	r1, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    mov	r0, sl
    mul	r0, r1
    add	r2, r2, r0
    add	r2, ip
    movs	r0, #255
    add	r1, r4, #0
    and	r1, r0
    lsl	r1, r1, #4
    mov	r0, r9
    ldrh	r5, [r2, #50]
    and	r0, r5
    orr	r0, r1
    strh	r0, [r2, #50]
    sub	r3, #1
    sub	r4, #1
    cmp	r4, r7
    bgt	.L_loop
.L_skip_3:
    ldr	r5, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mov	r9, r0
    mov	r2, r8
    mul	r2, r0
    add	r4, r2, r5
    ldrh	r3, [r4, #28]
    lsl	r1, r3, #19
    lsr	r1, r1, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    lsl	r1, r1, #6
    ldr	r0, =0xFFFFE03F
    and	r0, r3
    orr	r0, r1
    strh	r0, [r4, #28]
    add	r2, r7, r2
    ldr	r1, =UnkRam_02024AF4 - PlayerDuelData
    add	r0, r5, r1
    add	r2, r2, r0
    strb	r6, [r2, #0]
    movs	r0, #127
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r6
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mov	r2, r9
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r3, r1, r5
    movs	r0, #1
    mov	r1, r8
    and	r1, r0
    lsl	r2, r1, #7
    movs	r0, #12
    orr	r2, r0
    lsl	r2, r2, #12
    ldr	r0, [r3, #48]
    ldr	r1, =0xFFF00FFF
    and	r0, r1
    orr	r0, r2
    str	r0, [r3, #48]
    movs	r0, #255
    and	r7, r0
    lsl	r1, r7, #4
    ldr	r0, =0xFFFFF00F
    ldrh	r2, [r3, #50]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #50]
    ldr	r1, =card_number_to_id
    ldrh	r0, [r3, #36]
    lsl	r2, r0, #17
    lsr	r0, r2, #16
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_HOMUNCULUS_THE_ALCHEMIC_BEING
    cmp	r1, r0
    beq	.L_skip_4
    cmp	r1, r0
    bgt	.L_skip_5
    ldr	r0, =CARD_COPYCAT
    cmp	r1, r0
    beq	.L_skip_6
    b	.L_skip_7
    .ltorg
.L_skip_5:
    ldr	r0, =CARD_MEGAROCK_DRAGON
    cmp	r1, r0
    beq	.L_skip_8
    add	r0, #71
    cmp	r1, r0
    bne	.L_skip_7
.L_skip_6:
    movs	r0, #127
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r6
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r5
    ldr	r0, =0x0000FFFF
    strh	r0, [r1, #56]
    b	.L_skip_7
    .ltorg
.L_skip_8:
    movs	r0, #0
    b	.L_skip_9
.L_skip_4:
    ldr	r0, =card_stats
    lsr	r1, r2, #15
    add	r1, r1, r0
    ldr	r0, [r1, #0]
    lsr	r0, r0, #29
.L_skip_9:
    strh	r0, [r3, #56]
.L_skip_7:
    movs	r0, #1
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
