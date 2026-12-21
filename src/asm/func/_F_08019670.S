.file "_F_08019670.S"
.thumb
F_08019670:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r5, r0, #0
    ldr	r3, =Duelist
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r6, r1, r3
    add	r0, r6, #0
    add	r0, #59
    ldrb	r0, [r0, #0]
    mov	r8, r0
    add	r0, r5, #0
    bl	CanPlaceSpellCounter
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    lsl	r4, r5, #16
    lsr	r7, r4, #16
    movs	r0, #1
    add	r1, r7, #0
    movs	r2, #1
    bl	QueueActionParams
    ldr	r1, =card_number_to_id
    ldrh	r6, [r6, #36]
    lsl	r0, r6, #17
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldr	r1, =CARD_TOWER_OF_BABEL
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_2
    mov	r0, r8
    cmp	r0, #3
    bne	.L_skip_2
    add	r0, r5, #0
    movs	r1, #31
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_2
    movs	r0, #67
    add	r1, r7, #0
    movs	r2, #4
    bl	QueueActionParams
    movs	r0, #4
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    lsr	r1, r4, #16
    movs	r0, #68
    bl	QueueActionParam
    mov	r0, r8
    add	r0, #1
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
