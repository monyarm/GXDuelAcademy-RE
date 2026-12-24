.file "countUnusedCards.S"
.thumb
CountUnusedCards:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #28
    mov	r7, sp
    mov	r8, r0
    ldr	r0, [r7, #60]
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    str	r1, [r7, #24]
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    str	r2, [r7, #0]
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    str	r3, [r7, #4]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [r7, #8]
    mov	r1, sp
    add	r0, r1, #0
    str	r0, [r7, #20]
    ldr	r4, =card_total_number
    ldrh	r1, [r4, #0]
    lsl	r0, r1, #1
    add	r0, #5
    lsr	r0, r0, #2
    lsl	r0, r0, #2
    mov	r1, sp
    sub	r1, r1, r0
    mov	sp, r1
    mov	r0, sp
    str	r0, [r7, #12]
    movs	r1, #0
    str	r1, [r7, #16]
    bl	F_080AAFC8
    mov	r0, r8
    cmp	r0, #0
    beq	.L_skip
    ldrh	r1, [r4, #0]
    add	r1, #1
    lsl	r1, r1, #1
    bl	FastClearMemory
.L_skip:
    movs	r5, #1
    ldrh	r4, [r4, #0]
    cmp	r5, r4
    bgt	.L_skip_2
    mov	r6, r8
    add	r6, #2
    movs	r1, #2
    mov	sl, r1
    movs	r0, #0
    mov	r9, r0
.L_loop:
    ldr	r0, =SaveData
    add	r0, r9
    ldrh	r1, [r0, #4]
    lsr	r0, r1, #3
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    ldr	r1, [r7, #12]
    add	r1, sl
    ldrh	r1, [r1, #0]
    sub	r4, r0, r1
    cmp	r4, #0
    ble	.L_skip_3
    ldr	r0, =card_stats
    lsl	r1, r5, #2
    add	r1, r1, r0
    ldr	r1, [r1, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    beq	.L_skip_4
    cmp	r0, #21
    beq	.L_skip_5
    movs	r0, #192
    lsl	r0, r0, #12
    and	r1, r0
    lsr	r1, r1, #18
    ldr	r0, [r7, #24]
    asr	r0, r1
    b	.L_skip_6
    .ltorg
.L_skip_5:
    ldr	r1, [r7, #24]
    asr	r0, r1, #8
.L_skip_6:
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_7
    b	.L_skip_3
.L_skip_4:
    ldr	r1, [r7, #24]
    asr	r0, r1, #7
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
.L_skip_7:
    lsl	r0, r5, #16
    lsr	r0, r0, #16
    ldr	r1, [r7, #0]
    bl	GetCardStat
    cmp	r0, #0
    blt	.L_skip_8
    lsl	r1, r0, #16
    lsr	r1, r1, #16
    ldr	r0, [r7, #4]
    ldr	r2, [r7, #8]
    bl	F_080ABBA0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_3
.L_skip_8:
    ldr	r1, [r7, #16]
    add	r0, r1, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [r7, #16]
    mov	r0, r8
    cmp	r0, #0
    beq	.L_skip_3
    strh	r4, [r6, #0]
.L_skip_3:
    add	r6, #2
    movs	r1, #2
    add	sl, r1
    movs	r0, #12
    add	r9, r0
    add	r5, #1
    ldr	r0, =card_total_number
    ldrh	r0, [r0, #0]
    cmp	r5, r0
    ble	.L_loop
.L_skip_2:
    ldr	r0, [r7, #16]
    ldr	r1, [r7, #20]
    mov	sp, r1
    add	sp, #28
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
