.file "_F_0806AC18.S"
.thumb
F_0806AC18:
    push	{r4, r5, r6, lr}
    sub	sp, #256
    ldr	r6, =Duelist
    ldr	r0, =0x00005654
    add	r5, r6, r0
    ldrb	r0, [r5, #0]
    cmp	r0, #0
    bne	.L_skip
    ldr	r4, =str_select_monster_equipped_with_5_s_7_to_re
    ldr	r0, =CARD_ORD_4888
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    mov	r0, sp
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskQuestion
    ldrb	r0, [r5, #0]
    add	r0, #1
    strb	r0, [r5, #0]
    b	.L_skip_2
    .ltorg
.L_skip:
    movs	r0, #224
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r1, =0x00005668
    add	r0, r6, r1
    ldrb	r4, [r0, #0]
    ldr	r1, =0x00001318
    add	r0, r4, #0
    movs	r2, #1
    movs	r3, #2
    bl	F_0801231C
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #1
    bl	PlaySfx
    ldr	r3, =0x00005641
    add	r5, r6, r3
    movs	r0, #4
    ldrb	r1, [r5, #0]
    and	r0, r1
    movs	r2, #1
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r2, =0x00008001
.L_skip_3:
    add	r1, r4, #0
    add	r0, r2, #0
    movs	r2, #1
    bl	QueueActionParams
    ldr	r3, =TargetSelect - Duelist + TargetSelect_unk_46
    add	r0, r6, r3
    strh	r4, [r0, #0]
    movs	r0, #5
    ldrb	r5, [r5, #0]
    and	r0, r5
    cmp	r0, #1
    bne	.L_skip_4
    add	r2, r6, #0
    cmp	r4, #255
    beq	.L_skip_5
    lsr	r0, r4, #7
    movs	r1, #1
    eor	r0, r1
    lsl	r0, r0, #7
    movs	r1, #127
    and	r4, r1
    add	r1, r0, #0
    orr	r1, r4
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r1, #255
.L_skip_6:
    ldr	r3, =0x00005656
    add	r0, r2, r3
    strh	r1, [r0, #0]
.L_skip_4:
    movs	r0, #1
    b	.L_skip_7
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_skip_7:
    add	sp, #256
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
