.file "duelistAnnouncingMove.S"
.thumb
DuelistAnnouncingMove:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    mov	r9, r2
    ldr	r2, [sp, #28]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    lsl	r1, r1, #16
    lsr	r7, r1, #16
    lsl	r3, r3, #16
    lsr	r0, r3, #16
    lsl	r2, r2, #16
    lsr	r4, r2, #16
    movs	r5, #0
    movs	r6, #0
    cmp	r0, #0
    beq	.L_skip
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r5, r0, #0
.L_skip:
    cmp	r4, #0
    beq	.L_skip_2
    add	r0, r4, #0
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r6, r0, #0
.L_skip_2:
    mov	r0, r9
    add	r1, r5, #0
    add	r2, r6, #0
    bl	ReplaceMonsterOrSpellInTemplate
    ldr	r0, =0x00000101
    mov	r2, r8
    lsl	r1, r2, #24
    lsl	r2, r7, #24
    lsr	r1, r1, #8
    orr	r1, r2
    lsr	r1, r1, #16
    ldr	r3, =DuelState + 0x43B
    lsl	r2, r3, #16
    lsr	r2, r2, #16
    lsr	r3, r3, #16
    bl	QueueActionParams3
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
