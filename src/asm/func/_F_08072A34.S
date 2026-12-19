.file "_F_08072A34.S"
.thumb
F_08072A34:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r7, r0, #0
    movs	r4, #0
    ldr	r1, =PlayerDuelData
    ldr	r0, =UnkRam_02024D74 - PlayerDuelData
    add	r2, r1, r0
    ldrh	r3, [r2, #0]
    lsl	r0, r3, #19
    lsr	r0, r0, #25
    cmp	r4, r0
    bge	.L_skip
    add	r5, r1, #0
    ldr	r0, =0x000053AC
    add	r6, r5, r0
    ldr	r1, =card_number_to_id
    mov	r8, r1
    mov	r9, r5
    mov	ip, r2
.L_loop_2:
    add	r0, r4, r6
    ldrb	r3, [r0, #0]
    movs	r0, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r8
    ldrh	r0, [r0, #0]
    cmp	r0, r7
    bne	.L_skip_2
    add	r2, r4, #0
    cmp	r4, #0
    ble	.L_skip_3
    ldr	r1, =0x000053AB
    add	r0, r4, r1
    mov	r4, r9
    add	r1, r0, r4
.L_loop:
    ldrb	r0, [r1, #0]
    strb	r0, [r1, #1]
    sub	r1, #1
    sub	r2, #1
    cmp	r2, #0
    bgt	.L_loop
.L_skip_3:
    strb	r3, [r6, #0]
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_2:
    add	r4, #1
    mov	r1, ip
    ldrh	r1, [r1, #0]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    cmp	r4, r0
    blt	.L_loop_2
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
