.file "_F_080733C8.S"
.thumb
F_080733C8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r3, r0, #0
    mov	ip, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	r9, r2
    ldr	r0, =PlayerDuelData
    mov	r8, r0
    movs	r5, #127
    add	r0, r3, #0
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r7, #128
    add	r0, r3, #0
    and	r0, r7
    asr	r0, r0, #7
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r8
    ldr	r0, [r1, #48]
    lsl	r6, r0, #12
    lsr	r0, r6, #24
    add	r2, r7, #0
    and	r2, r0
    mov	r0, ip
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    mov	r0, ip
    and	r0, r7
    asr	r0, r0, #7
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r8
    ldr	r0, [r1, #48]
    lsl	r4, r0, #12
    lsr	r1, r4, #24
    add	r0, r7, #0
    and	r0, r1
    cmp	r2, r0
    beq	.L_skip
    mov	r0, r9
    cmp	r0, #0
    beq	.L_skip_2
    lsr	r0, r6, #24
    add	r1, r7, #0
    and	r1, r0
    lsr	r2, r4, #24
    add	r0, r7, #0
    and	r0, r2
    cmp	r1, r0
    bls	.L_skip
.L_loop:
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    lsr	r0, r6, #24
    add	r1, r7, #0
    and	r1, r0
    lsr	r2, r4, #24
    add	r0, r7, #0
    and	r0, r2
    cmp	r1, r0
    bcc	.L_loop
.L_skip:
    movs	r1, #127
    add	r0, r3, #0
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r5, #128
    and	r3, r5
    asr	r0, r3, #7
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r4
    add	r2, r2, r0
    mov	r6, r8
    add	r6, #40
    add	r2, r2, r6
    mov	r0, ip
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    mov	r3, ip
    and	r3, r5
    asr	r0, r3, #7
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r6
    ldr	r2, [r2, #0]
    ldr	r0, [r1, #0]
    cmp	r2, r0
    bcs	.L_return
    movs	r0, #1
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
