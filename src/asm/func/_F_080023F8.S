.file "_F_080023F8.S"
.thumb
F_080023F8:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #4
    add	r4, r0, #0
    ldr	r0, [sp, #24]
    lsl	r1, r1, #16
    lsr	r6, r1, #16
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    lsl	r3, r3, #16
    lsr	r7, r3, #16
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    ldr	r0, =PlayerDuelData
    mov	ip, r0
    movs	r3, #127
    and	r3, r2
    lsl	r1, r3, #2
    add	r1, r1, r3
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r2, r0, #17
    sub	r3, #100
    lsl	r3, r3, #24
    lsr	r3, r3, #24
    cmp	r3, #26
    bhi	.L_skip
    str	r5, [sp, #0]
    add	r0, r4, #0
    add	r1, r6, #0
    add	r3, r7, #0
    bl	F_08002334
    b	.L_skip_2
    .ltorg
.L_skip:
    str	r5, [sp, #0]
    add	r0, r4, #0
    add	r1, r6, #0
    add	r3, r7, #0
    bl	F_08002254
.L_skip_2:
    add	sp, #4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
