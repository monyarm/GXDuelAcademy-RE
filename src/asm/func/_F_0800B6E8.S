.file "_F_0800B6E8.S"
.thumb
F_0800B6E8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    lsl	r0, r0, #24
    lsr	r6, r0, #24
    movs	r3, #0
    ldr	r1, =CardListData
    ldr	r2, =CardListData_unk_70BE_0
    add	r0, r1, r2
    ldrh	r5, [r0, #0]
    cmp	r3, r5
    bge	.L_skip
    ldr	r0, =PlayerDuelData
    mov	sl, r0
    movs	r1, #127
    mov	r9, r1
    movs	r2, #128
    mov	r8, r2
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mov	ip, r0
    add	r1, r6, #0
    mov	r2, r9
    and	r1, r2
    add	r0, r6, #0
    mov	r2, r8
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mov	r2, ip
    mul	r2, r0
    ldr	r4, =CardListData
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    add	r0, r0, r2
    mov	r1, sl
    add	r7, r0, r1
.L_loop:
    ldr	r0, [r4, #0]
    lsl	r0, r0, #13
    lsr	r2, r0, #24
    cmp	r2, r6
    beq	.L_return
    add	r0, r2, #0
    mov	r1, r9
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    mov	r0, r8
    and	r2, r0
    asr	r0, r2, #7
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, sl
    ldrh	r1, [r1, #36]
    lsl	r1, r1, #17
    ldrh	r2, [r7, #36]
    lsl	r0, r2, #17
    cmp	r1, r0
    beq	.L_return
    add	r4, #4
    add	r3, #1
    cmp	r3, r5
    blt	.L_loop
.L_skip:
    ldr	r0, =CardListData
    ldr	r1, =CardListData_unk_70BE_0
    add	r4, r0, r1
    ldrh	r2, [r4, #0]
    lsl	r3, r2, #2
    add	r3, r0, r3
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
    ldr	r1, =CardListData
    add	r2, r1, r2
    lsl	r3, r6, #11
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFF807FF
    and	r0, r1
    orr	r0, r3
    str	r0, [r2, #0]
    ldrh	r2, [r4, #0]
    lsl	r1, r2, #2
    ldr	r0, =CardListData
    add	r1, r0, r1
    movs	r0, #25
    neg	r0, r0
    ldrb	r2, [r1, #2]
    and	r0, r2
    strb	r0, [r1, #2]
    ldrh	r0, [r4, #0]
    add	r0, #1
    strh	r0, [r4, #0]
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
