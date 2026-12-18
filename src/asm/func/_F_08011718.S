.file "_F_08011718.S"
.thumb
F_08011718:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    mov	ip, r1
    movs	r5, #0
    movs	r4, #0
    ldr	r3, =PlayerDuelData
    ldr	r6, =PLAYER_DUEL_DATA_SIZE
    add	r2, r0, #0
    mul	r2, r6
    add	r0, r2, r3
    ldr	r0, [r0, #28]
    lsl	r1, r0, #12
    lsr	r0, r1, #25
    cmp	r5, r0
    bge	.L_skip
    ldr	r0, =card_number_to_id
    mov	r9, r0
    add	r7, r3, #0
    mov	r8, r6
    add	r6, r1, #0
    ldr	r1, =0x00002924
    add	r0, r7, r1
    add	r3, r2, r0
.L_loop:
    ldrb	r2, [r3, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r7
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldrh	r0, [r0, #0]
    cmp	r0, ip
    bne	.L_skip_2
    add	r5, #1
.L_skip_2:
    add	r3, #1
    add	r4, #1
    lsr	r0, r6, #25
    cmp	r4, r0
    blt	.L_loop
.L_skip:
    add	r0, r5, #0
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
