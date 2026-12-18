.file "_F_0806149C.S"
.thumb
F_0806149C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r5, r0, #0
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    mov	r8, r4
    ldr	r3, =card_stats
    ldr	r0, =PlayerDuelData
    mov	ip, r0
    ldrh	r1, [r5, #0]
    lsl	r2, r1, #23
    lsr	r1, r2, #24
    movs	r7, #127
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r6, #128
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_skip
    add	r0, r4, #0
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r4, #0
    and	r0, r6
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r2
    add	r1, r1, r0
    add	r1, ip
    add	r0, r1, #0
    add	r0, #51
    ldrb	r2, [r0, #0]
    lsl	r0, r2, #27
    cmp	r0, #0
    blt	.L_skip
    lsl	r0, r2, #26
    cmp	r0, #0
    bge	.L_skip
    ldr	r0, =card_number_to_id
    ldrh	r1, [r1, #36]
    lsl	r1, r1, #17
    lsr	r1, r1, #16
    add	r1, r1, r0
    ldr	r0, =0x0000129C
    ldrh	r1, [r1, #0]
    cmp	r1, r0
    beq	.L_skip_2
.L_skip:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_2:
    movs	r0, #1
    ldrb	r1, [r5, #0]
    and	r0, r1
    movs	r1, #58
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r1, =0x0000803A
.L_skip_3:
    add	r0, r1, #0
    mov	r1, r8
    bl	F_08022084
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    mov	r1, r8
    bl	F_0801AA84
    movs	r0, #1
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
