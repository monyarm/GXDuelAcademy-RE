.file "cardPileBackgroundLoad.S"
.thumb
CardPileBackgroundLoad:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #20
    str	r0, [sp, #0]
    ldr	r0, [sp, #52]
    ldr	r6, [sp, #56]
    lsl	r1, r1, #16
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    str	r2, [sp, #4]
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    str	r3, [sp, #8]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #12]
    lsr	r1, r1, #15
    ldr	r0, =REG_BG0CNT
    add	r1, r1, r0
    ldrh	r0, [r1, #0]
    movs	r2, #12
    and	r2, r0
    add	r5, r6, #0
    ldrh	r1, [r5, #0]
    lsl	r0, r1, #1
    add	r1, r0, #0
    add	r1, #8
    add	r1, r5, r1
    str	r1, [sp, #16]
    add	r0, #16
    add	r4, r5, r0
    lsl	r2, r2, #12
    ldr	r1, [sp, #12]
    lsl	r0, r1, #5
    movs	r1, #192
    lsl	r1, r1, #19
    add	r0, r0, r1
    add	r2, r2, r0
    ldr	r0, [sp, #16]
    ldrh	r0, [r0, #0]
    lsl	r3, r0, #5
    add	r1, r4, r3
    mov	sl, r1
    movs	r0, #8
    add	r0, sl
    mov	r8, r0
    movs	r1, #7
    add	r0, r2, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    add	r0, r4, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
.L_skip:
    add	r0, r2, #0
    add	r1, r4, #0
    add	r2, r3, #0
    bl	LoadDataInWordChuncks
    b	.L_skip_3
    .ltorg
.L_skip_2:
    add	r0, r2, #0
    add	r1, r4, #0
    add	r2, r3, #0
    bl	CopyWords64
.L_skip_3:
    ldr	r1, [sp, #8]
    lsl	r0, r1, #5
    movs	r1, #160
    lsl	r1, r1, #19
    add	r0, r0, r1
    add	r1, r6, #0
    add	r1, #8
    ldrh	r5, [r5, #0]
    lsl	r2, r5, #1
    bl	LoadDataInWordChuncks
    movs	r2, #0
    mov	r9, r2
    b	.L_skip_4
.L_loop:
    mov	r1, r8
    ldrh	r0, [r1, #0]
    movs	r2, #2
    add	r8, r2
    mov	r5, r8
    ldrh	r6, [r5, #0]
    add	r8, r2
    movs	r1, #63
    mov	ip, r1
    mov	r2, ip
    and	r2, r0
    mov	ip, r2
    movs	r5, #255
    lsl	r5, r5, #8
    and	r0, r5
    ldr	r7, [sp, #0]
    lsr	r3, r0, #3
    orr	r2, r3
    add	r4, r6, #0
    movs	r0, #192
    lsl	r0, r0, #4
    and	r4, r0
    ldr	r1, [sp, #8]
    lsl	r0, r1, #12
    add	r0, r6, r0
    ldr	r5, =~CardListHalf_chosen_MASK
    add	r1, r5, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    mov	r0, ip
    cmp	r0, #31
    bls	.L_skip_5
    movs	r1, #128
    lsl	r1, r1, #4
    add	r7, r7, r1
    sub	r0, #32
    orr	r3, r0
    lsl	r0, r3, #16
    lsr	r2, r0, #16
.L_skip_5:
    ldr	r1, [sp, #4]
    add	r0, r2, r1
    lsl	r0, r0, #16
    ldr	r2, =0x000003FF
    and	r6, r2
    lsr	r0, r0, #15
    add	r0, r0, r7
    ldr	r2, [sp, #12]
    add	r1, r6, r2
    orr	r4, r1
    orr	r5, r4
    strh	r5, [r0, #0]
    mov	r0, r9
    add	r0, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r9, r0
.L_skip_4:
    mov	r5, sl
    ldrh	r5, [r5, #0]
    cmp	r9, r5
    bcc	.L_loop
    ldr	r1, [sp, #16]
    ldrh	r0, [r1, #0]
    add	sp, #20
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
