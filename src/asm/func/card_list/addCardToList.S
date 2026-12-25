.file "addCardToList.S"
.thumb
AddCardToList:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    ldr	r4, [sp, #28]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	ip, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	r9, r2
    lsl	r3, r3, #16
    lsr	r6, r3, #16
    lsl	r4, r4, #16
    lsr	r7, r4, #16
    ldr	r0, =CARD_LIST_HALF_SIZE
    add	r1, r6, #0
    mul	r1, r0
    ldr	r0, =CardListData
    add	r5, r1, r0
    ldr	r0, =0x000070BC
    add	r1, r5, r0
    movs	r0, #15
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip:
    mov	r1, ip
    cmp	r1, #0
    bne	.L_skip_2
    movs	r4, #0
    b	.L_skip_3
.L_loop:
    add	r0, r6, #0
    add	r1, r4, #0
    bl	GetCardListCard
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, r7
    bne	.L_skip_4
    lsl	r0, r4, #2
    add	r3, r5, r0
    ldr	r1, =0x000070BC
    add	r0, r5, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    lsl	r4, r4, #16
    cmp	r0, #0
    beq	.L_skip_5
    cmp	r0, #1
    bne	.L_skip_6
    lsr	r3, r4, #16
    mov	r0, r8
    mov	r1, r9
    add	r2, r5, #0
    bl	AddCopyToDeckList
    b	.L_skip_5
    .ltorg
.L_skip_6:
    ldr	r2, [r3, #0]
    lsl	r1, r2, #13
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #11
    ldr	r0, =0xFFF807FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
.L_skip_5:
    lsr	r0, r4, #16
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    add	r4, #1
.L_skip_3:
    ldr	r2, =0x000070BE
    add	r0, r5, r2
    ldrh	r0, [r0, #0]
    cmp	r4, r0
    blt	.L_loop
.L_skip_2:
    ldr	r0, =0x000070BE
    add	r4, r5, r0
    ldrh	r0, [r4, #0]
    add	r1, r0, #1
    strh	r1, [r4, #0]
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r3, r5, r0
    movs	r0, #25
    neg	r0, r0
    ldrb	r1, [r3, #2]
    and	r0, r1
    strb	r0, [r3, #2]
    ldr	r2, =0x000007FF
    add	r0, r2, #0
    add	r1, r7, #0
    and	r1, r0
    ldr	r0, =0xFFFFF800
    ldrh	r2, [r3, #0]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #0]
    ldr	r0, =0x000070BC
    add	r1, r5, r0
    movs	r0, #15
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #1
    bne	.L_skip_7
    ldr	r0, [r3, #0]
    ldr	r1, =0xFFF807FF
    and	r0, r1
    str	r0, [r3, #0]
    ldrh	r3, [r4, #0]
    sub	r3, #1
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    mov	r0, r8
    mov	r1, r9
    add	r2, r5, #0
    bl	AddCopyToDeckList
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r0, [r3, #0]
    ldr	r1, =0xFFF807FF
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #4
    orr	r0, r1
    str	r0, [r3, #0]
    mov	r1, r8
    cmp	r1, #0
    beq	.L_skip_8
    ldrh	r2, [r4, #0]
    sub	r2, #1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    add	r0, r5, #0
    add	r1, r7, #0
    bl	AddToCardGroups
.L_skip_8:
    ldrh	r0, [r4, #0]
    sub	r0, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
