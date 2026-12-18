.file "conditionBackupSoldier.S"
.thumb
ConditionBackupSoldier:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r6, r0, #0
    mov	r9, r1
    movs	r0, #0
    mov	ip, r0
    movs	r4, #0
    ldr	r2, =PlayerDuelData
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r0, r0, r2
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r4, r0
    bge	.L_skip
    add	r7, r2, #0
    add	r5, r1, #0
    ldr	r0, =0x00002924
    add	r0, r0, r7
    mov	r8, r0
.L_loop:
    ldrb	r1, [r6, #0]
    lsl	r3, r1, #31
    lsr	r0, r3, #31
    add	r1, r0, #0
    mul	r1, r5
    add	r1, r4, r1
    add	r1, r8
    movs	r0, #127
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    lsr	r0, r3, #31
    add	r1, r0, #0
    mul	r1, r5
    add	r1, r4, r1
    add	r1, r8
    movs	r0, #128
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r5
    add	r2, r2, r0
    add	r2, r2, r7
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    ldr	r1, =card_stats
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_skip_2
    movs	r0, #1
    add	ip, r0
.L_skip_2:
    mov	r1, ip
    cmp	r1, #4
    ble	.L_skip_3
    add	r0, r6, #0
    mov	r1, r9
    bl	ConditionDeckHasMatch
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .ltorg
.L_skip_3:
    add	r4, #1
    lsr	r0, r3, #31
    mul	r0, r5
    add	r0, r0, r7
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r4, r0
    blt	.L_loop
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
