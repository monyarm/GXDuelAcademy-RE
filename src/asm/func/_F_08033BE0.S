.file "_F_08033BE0.S"
.thumb
F_08033BE0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r7, r0, #0
    movs	r4, #0
    movs	r5, #0
    ldr	r0, =PlayerDuelData
    mov	r9, r0
    ldrb	r3, [r7, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mov	sl, r1
    mov	r1, sl
    mul	r1, r0
    add	r0, r1, #0
    add	r0, r9
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r4, r0
    bge	.L_skip
    mov	r6, sl
    ldr	r0, =UnkRam_02024B74 - PlayerDuelData
    add	r0, r9
    mov	r8, r0
    ldr	r1, =0x0000129B
    mov	ip, r1
.L_loop:
    lsl	r3, r3, #31
    lsr	r0, r3, #31
    add	r1, r0, #0
    mul	r1, r6
    add	r1, r5, r1
    add	r1, r8
    movs	r0, #127
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    lsr	r3, r3, #31
    add	r1, r3, #0
    mul	r1, r6
    add	r1, r5, r1
    add	r1, r8
    movs	r0, #128
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r6
    add	r2, r2, r0
    ldr	r0, =PlayerDuelData
    add	r2, r2, r0
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    cmp	r1, ip
    beq	.L_skip_2
    cmp	r1, ip
    bgt	.L_skip_3
    ldr	r0, =CARD_ALPHA_THE_MAGNET_WARRIOR
    cmp	r1, r0
    beq	.L_skip_4
    b	.L_skip_5
    .ltorg
.L_skip_3:
    ldr	r0, =CARD_GAMMA_THE_MAGNET_WARRIOR
    cmp	r1, r0
    beq	.L_skip_6
    b	.L_skip_5
    .ltorg
.L_skip_4:
    movs	r0, #1
    b	.L_skip_7
.L_skip_2:
    movs	r0, #2
    b	.L_skip_7
.L_skip_6:
    movs	r0, #4
.L_skip_7:
    orr	r4, r0
.L_skip_5:
    add	r5, #1
    ldrb	r3, [r7, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    mov	r1, sl
    mul	r1, r0
    add	r0, r1, #0
    add	r0, r9
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r5, r0
    blt	.L_loop
.L_skip:
    cmp	r4, #7
    bne	.L_skip_8
    movs	r0, #1
    b	.L_return
.L_skip_8:
    movs	r0, #0
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
