.file "_F_08059EDC.S"
.thumb
F_08059EDC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    mov	ip, r1
    movs	r4, #0
    ldr	r6, =PlayerDuelData
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    add	r5, r0, #0
    mul	r5, r7
    add	r2, r5, r6
    ldrb	r0, [r2, #27]
    lsr	r1, r0, #7
    ldrb	r3, [r2, #28]
    movs	r0, #63
    and	r0, r3
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r4, r0
    bge	.L_skip
    mov	sl, r7
    ldr	r1, =card_number_to_id
    mov	r9, r1
    mov	r8, r2
    str	r3, [sp, #0]
    ldr	r2, =UnkRam_02024A74 - PlayerDuelData
    add	r0, r6, r2
    add	r3, r5, r0
    ldr	r1, =ritual_table
    mov	r7, ip
    lsl	r0, r7, #2
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #19
    lsr	r5, r0, #19
.L_loop:
    ldrb	r2, [r3, #0]
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mov	r7, sl
    mul	r7, r1
    add	r1, r7, #0
    add	r0, r0, r1
    add	r0, r0, r6
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldrh	r0, [r0, #0]
    cmp	r0, r5
    bne	.L_skip_2
    add	r0, r2, #0
    b	.L_skip_3
    .ltorg
.L_skip_2:
    add	r3, #1
    add	r4, #1
    mov	r0, r8
    ldrb	r0, [r0, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    ldr	r2, [sp, #0]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r4, r0
    blt	.L_loop
.L_skip:
    movs	r0, #255
.L_skip_3:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
