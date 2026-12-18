.file "_F_08031540.S"
.thumb
F_08031540:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #24
    add	r7, r0, #0
    add	r6, r1, #0
    cmp	r7, #0
    beq	.L_skip
    ldrh	r1, [r7, #0]
    lsl	r0, r1, #23
    lsr	r0, r0, #24
    cmp	r0, r6
    beq	.L_skip
    add	r0, r6, #0
    movs	r1, #33
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip
    mov	r0, sp
    add	r1, r7, #0
    movs	r2, #24
    bl	LoadDataInWordChuncks
    mov	r5, sp
    ldr	r4, =PlayerDuelData
    movs	r0, #127
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r3, #128
    add	r0, r6, #0
    and	r0, r3
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    lsl	r3, r3, #16
    lsr	r3, r3, #23
    movs	r0, #2
    neg	r0, r0
    ldrb	r1, [r5, #0]
    and	r0, r1
    orr	r0, r3
    strb	r0, [r5, #0]
    mov	r2, sp
    movs	r0, #255
    and	r6, r0
    lsl	r1, r6, #1
    ldr	r0, =0xFFFFFE01
    ldrh	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    mov	r0, sp
    add	r1, r7, #0
    bl	F_08030834
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_skip_2
    .ltorg
.L_skip:
    movs	r0, #0
.L_skip_2:
    add	sp, #24
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
