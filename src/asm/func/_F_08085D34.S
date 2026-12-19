.file "_F_08085D34.S"
.thumb
F_08085D34:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    ldr	r7, =CardListData
    ldr	r1, =CardListParams
    add	r1, #44
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =PlayerDuelData
    mov	ip, r0
    ldr	r1, =CardListData_unk_70C0_0
    add	r0, r7, r1
    ldrh	r0, [r0, #0]
    lsl	r2, r0, #20
    lsr	r0, r2, #18
    add	r0, r0, r7
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    movs	r5, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #18
    add	r2, r2, r7
    ldr	r0, [r2, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #31
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r4
    add	r1, r1, r0
    add	r1, ip
    ldr	r3, [r1, #48]
    lsl	r3, r3, #12
    lsl	r0, r6, #2
    add	r0, r0, r7
    ldr	r2, [r0, #0]
    lsl	r2, r2, #13
    lsr	r2, r2, #24
    add	r1, r2, #0
    and	r1, r5
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    add	r1, r2, #0
    mul	r1, r4
    add	r0, r0, r1
    add	r0, ip
    ldr	r0, [r0, #48]
    lsl	r0, r0, #12
    lsr	r3, r3, #24
    lsr	r0, r0, #24
    cmp	r3, r0
    beq	.L_return
.L_skip:
    movs	r0, #0
    bl	F_0808596C
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
