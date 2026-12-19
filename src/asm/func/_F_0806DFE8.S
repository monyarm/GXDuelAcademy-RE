.file "_F_0806DFE8.S"
.thumb
F_0806DFE8:
    push	{r4, r5, r6, r7, lr}
    movs	r3, #0
    movs	r5, #0
    ldr	r6, =PlayerDuelData
    movs	r1, #11
    mul	r1, r0
    ldr	r7, =card_number_to_id
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r0, r6, r2
    add	r4, r1, r0
.L_loop:
    ldrb	r2, [r4, #0]
    cmp	r2, #255
    beq	.L_skip
    movs	r1, #127
    and	r1, r2
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r2, r0, r6
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r0, r7
    ldrh	r2, [r0, #0]
    ldr	r0, =0x0000111A
    cmp	r2, r0
    beq	.L_skip_2
    cmp	r2, r0
    bgt	.L_skip_3
    sub	r0, #1
    cmp	r2, r0
    beq	.L_skip_4
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, =0x0000111B
    cmp	r2, r0
    beq	.L_skip_5
    b	.L_skip
    .ltorg
.L_skip_4:
    movs	r0, #1
    orr	r3, r0
    b	.L_skip
.L_skip_2:
    movs	r0, #2
    b	.L_skip_6
.L_skip_5:
    movs	r0, #4
.L_skip_6:
    orr	r3, r0
    lsl	r0, r3, #16
    lsr	r3, r0, #16
.L_skip:
    add	r4, #1
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop
    cmp	r3, #7
    beq	.L_skip_7
    movs	r0, #0
    b	.L_return
.L_skip_7:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
