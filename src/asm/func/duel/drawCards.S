.file "drawCards.S"
.thumb
DrawCards:
    push	{r4, r5, r6, lr}
    sub	sp, #16
    add	r4, r0, #0
    add	r6, r1, #0
    cmp	r6, #0
    ble	.L_skip
    ldr	r0, =Duelist
    ldr	r1, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    cmp	r0, r4
    bne	.L_skip_2
    movs	r0, #28
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
.L_skip_2:
    ldr	r0, =0x0000178B
    movs	r3, #1
    sub	r5, r3, r4
    add	r2, r3, #0
    lsl	r2, r5
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #14
    str	r1, [sp, #0]
    str	r3, [sp, #4]
    add	r1, sp, #12
    str	r1, [sp, #8]
    movs	r1, #255
    bl	FindCardInZones
    cmp	r0, #0
    beq	.L_skip_3
    add	r0, sp, #12
    ldrb	r1, [r0, #0]
    add	r0, r5, #0
    bl	F_0801AAA4
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #37
    cmp	r4, #0
    beq	.L_skip_4
    ldr	r0, =0x00008025
.L_skip_4:
    lsl	r2, r6, #16
    lsr	r2, r2, #16
    movs	r1, #1
    bl	QueueActionParams
    movs	r0, #1
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_skip_5:
    add	sp, #16
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r5, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	ip, r1
    movs	r4, #0
    ldr	r6, =Duelist
    ldr	r0, =DUELIST_SIZE
    mov	r8, r0
    mov	r3, r8
    mul	r3, r5
    add	r2, r3, r6
    ldrb	r7, [r2, #27]
    lsr	r1, r7, #7
    movs	r0, #63
    ldrb	r7, [r2, #28]
    and	r0, r7
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r4, r0
    bge	.L_skip_6
    mov	r9, r3
    add	r3, r2, #0
.L_loop:
    mov	r1, r9
    add	r0, r4, r1
    ldr	r2, =Duelist_hand
    add	r1, r6, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mov	r7, r8
    mul	r7, r1
    add	r1, r7, #0
    add	r0, r0, r1
    add	r0, r0, r6
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, ip
    bne	.L_skip_7
    add	r0, r5, #0
    add	r1, r2, #0
    movs	r2, #0
    bl	MoveCardToGraveyard
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_7:
    add	r4, #1
    ldrb	r0, [r3, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r2, [r3, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r4, r0
    blt	.L_loop
.L_skip_6:
    movs	r0, #0
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
