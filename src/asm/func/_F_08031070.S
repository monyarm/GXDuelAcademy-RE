.file "_F_08031070.S"
.thumb
F_08031070:
    push	{r4, r5, lr}
    sub	sp, #24
    lsl	r1, r1, #16
    lsr	r5, r1, #16
    mov	r2, sp
    movs	r1, #1
    and	r0, r1
    movs	r1, #2
    neg	r1, r1
    ldrb	r3, [r2, #0]
    and	r1, r3
    orr	r1, r0
    strb	r1, [r2, #0]
    movs	r1, #255
    and	r1, r5
    lsl	r1, r1, #1
    ldr	r0, =0xFFFFFE01
    ldrh	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r0, [sp, #0]
    ldr	r1, =0xFFF81FFF
    and	r0, r1
    str	r0, [sp, #0]
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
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
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_PITCH_BLACK_POWER_STONE
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    bgt	.L_skip_2
    ldr	r0, =CARD_ORD_4851
    cmp	r1, r0
    beq	.L_skip
    ldr	r0, =CARD_CATHEDRAL_OF_NOBLES
    cmp	r1, r0
    beq	.L_skip
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r0, =CARD_MASS_DRIVER
    cmp	r1, r0
    beq	.L_skip
    ldr	r0, =CARD_SPARK_GUN
    cmp	r1, r0
    bne	.L_skip_3
.L_skip:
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
    add	r1, r1, r3
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_3
    add	r0, r5, #0
    movs	r1, #32
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_3
    mov	r2, sp
    ldrb	r1, [r2, #1]
    movs	r0, #31
    neg	r0, r0
    and	r0, r1
    movs	r1, #12
    orr	r0, r1
    strb	r0, [r2, #1]
.L_skip_3:
    mov	r0, sp
    movs	r1, #0
    bl	F_08030834
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	sp, #24
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
