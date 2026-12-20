.file "removeSpellCounters.S"
.thumb
RemoveSpellCounters:
    push	{r4, r5, r6, r7, lr}
    add	r5, r0, #0
    add	r6, r1, #0
    ldr	r3, =Duelist
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r7, #128
    add	r0, r5, #0
    and	r0, r7
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r4, r1, r3
    add	r0, r4, #0
    add	r0, #59
    ldrb	r2, [r0, #0]
    cmp	r2, #0
    beq	.L_return
    cmp	r2, r6
    ble	.L_skip
    sub	r2, r2, r6
    lsl	r1, r5, #16
    lsr	r1, r1, #16
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r0, #67
    bl	DrawDialogueNumber
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    lsl	r0, r5, #16
    lsr	r6, r0, #16
    movs	r0, #70
    add	r1, r6, #0
    bl	QueueActionParam
    ldr	r1, =card_number_to_id
    ldrh	r2, [r4, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldr	r1, =CARD_PITCH_BLACK_POWER_STONE
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_return
    ldr	r1, [r4, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r7, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    add	r1, r5, #0
    add	r2, r6, #0
    bl	DestroyCard
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
