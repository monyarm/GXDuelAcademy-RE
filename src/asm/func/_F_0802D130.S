.file "_F_0802D130.S"
.thumb
F_0802D130:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    movs	r5, #0
    ldr	r6, =PlayerDuelData
    ldr	r0, =card_number_to_id
    mov	r8, r0
    ldr	r7, =0x000013F2
.L_loop_2:
    movs	r4, #5
.L_loop:
    movs	r0, #11
    mul	r0, r5
    add	r0, r4, r0
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r1, r6, r2
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip
    movs	r0, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r6
    ldrh	r2, [r1, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r8
    ldrh	r0, [r0, #0]
    cmp	r0, r7
    bne	.L_skip
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip
    add	r0, r3, #0
    movs	r1, #31
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip:
    add	r4, #1
    cmp	r4, #9
    ble	.L_loop
    add	r5, #1
    cmp	r5, #1
    ble	.L_loop_2
    movs	r0, #1
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
