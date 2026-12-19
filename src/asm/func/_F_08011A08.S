.file "_F_08011A08.S"
.thumb
F_08011A08:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    mov	ip, r1
    movs	r5, #0
    ldr	r6, =PlayerDuelData
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    add	r4, r0, #0
    mul	r4, r7
    add	r1, r4, r6
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r3, r0, #1
    orr	r3, r2
    cmp	r5, r3
    bge	.L_skip
    ldr	r1, =card_number_to_id
    mov	r8, r1
    ldr	r1, =UnkRam_02024A74 - PlayerDuelData
    add	r0, r6, r1
    add	r4, r4, r0
.L_loop:
    ldrb	r2, [r4, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r1, r6
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r8
    ldrh	r0, [r0, #0]
    cmp	r0, ip
    bne	.L_skip_2
    add	r5, #1
.L_skip_2:
    add	r4, #1
    sub	r3, #1
    cmp	r3, #0
    bne	.L_loop
.L_skip:
    add	r0, r5, #0
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
