.file "removeCardFromEffectRegister.S"
.thumb
RemoveCardFromEffectRegister:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #24
    lsr	r6, r0, #24
    ldr	r7, =CardListData
    movs	r1, #0
    ldr	r2, =CardListData_unk_70BE_0
    add	r0, r7, r2
    ldrh	r0, [r0, #0]
    cmp	r1, r0
    bge	.L_skip
    add	r3, r0, #0
    add	r2, r7, #0
.L_loop:
    ldr	r0, [r2, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    cmp	r0, r6
    beq	.L_return
    add	r2, #4
    add	r1, #1
    cmp	r1, r3
    blt	.L_loop
.L_skip:
    ldr	r0, =CardListData_unk_70BE_0
    add	r4, r7, r0
    ldrh	r2, [r4, #0]
    lsl	r3, r2, #2
    add	r3, r7, r3
    ldr	r5, =PlayerDuelData
    movs	r0, #127
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r6
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r1, r1, #21
    lsr	r1, r1, #21
    ldr	r0, =0xFFFFF800
    ldrh	r2, [r3, #0]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #0]
    ldrh	r0, [r4, #0]
    lsl	r2, r0, #2
    add	r2, r7, r2
    lsl	r3, r6, #11
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFF807FF
    and	r0, r1
    orr	r0, r3
    str	r0, [r2, #0]
    ldrh	r2, [r4, #0]
    lsl	r1, r2, #2
    add	r1, r7, r1
    movs	r0, #25
    neg	r0, r0
    ldrb	r2, [r1, #2]
    and	r0, r2
    strb	r0, [r1, #2]
    ldrh	r0, [r4, #0]
    add	r0, #1
    strh	r0, [r4, #0]
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
