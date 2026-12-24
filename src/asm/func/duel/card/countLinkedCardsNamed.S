.file "countLinkedCardsNamed.S"
.thumb
CountLinkedCardsNamed:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    mov	r9, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    str	r1, [sp, #0]
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    str	r2, [sp, #4]
    movs	r0, #0
    mov	r8, r0
    ldr	r4, =Duelist
    movs	r2, #127
    mov	r1, r9
    and	r2, r1
    lsl	r0, r2, #2
    add	r0, r0, r2
    lsl	r0, r0, #4
    movs	r1, #128
    mov	r3, r9
    and	r1, r3
    asr	r1, r1, #7
    ldr	r3, =DUELIST_SIZE
    mul	r1, r3
    add	r0, r0, r1
    add	r0, r0, r4
    add	r0, #62
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    movs	r1, #0
    mov	sl, r1
    cmp	r0, #0
    beq	.L_skip
    add	r7, r2, #0
.L_loop:
    mov	r2, r8
    lsl	r1, r2, #1
    lsl	r0, r7, #2
    add	r0, r0, r7
    lsl	r0, r0, #4
    add	r1, r1, r0
    movs	r0, #128
    mov	r2, r9
    and	r0, r2
    asr	r5, r0, #7
    add	r0, r5, #0
    mul	r0, r3
    add	r1, r1, r0
    ldr	r3, =Duelist + Duelist_cards + 0x1C
    add	r1, r1, r3
    ldrb	r4, [r1, #0]
    ldr	r0, [sp, #4]
    cmp	r0, #0
    beq	.L_skip_2
    add	r0, r4, #0
    movs	r1, #31
    bl	TestCardFlagAt
.L_skip_2:
    ldr	r6, =Duelist
    movs	r3, #127
    add	r0, r4, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r0, r4, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r6
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    ldr	r1, [sp, #0]
    cmp	r0, r1
    bne	.L_skip_3
    movs	r0, #1
    add	sl, r0
.L_skip_3:
    movs	r1, #1
    add	r8, r1
    mov	r1, r9
    and	r1, r3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    add	r3, r2, #0
    add	r1, r5, #0
    mul	r1, r3
    add	r0, r0, r1
    add	r0, r0, r6
    add	r0, #62
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r8, r0
    blt	.L_loop
.L_skip:
    mov	r0, sl
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
