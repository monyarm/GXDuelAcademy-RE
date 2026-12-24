.file "_F_08076098.S"
.thumb
F_08076098:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    add	r6, r1, #0
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    mov	r1, sp
    bl	GetBanishCost
    str	r0, [sp, #4]
    movs	r0, #121
    neg	r0, r0
    ldrb	r1, [r6, #3]
    and	r0, r1
    strb	r0, [r6, #3]
    movs	r7, #0
    ldr	r3, [sp, #4]
    cmp	r7, r3
    bge	.L_skip
.L_loop_3:
    movs	r0, #0
    mov	r8, r0
    movs	r2, #0
    ldr	r3, =Duelist
    ldr	r1, =DUELIST_SIZE + Duelist_deck_count
    add	r0, r3, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    add	r1, r7, #1
    str	r1, [sp, #8]
    cmp	r8, r0
    bge	.L_skip_2
    lsl	r1, r7, #1
    add	r0, r6, #4
    add	r0, r0, r1
    mov	sl, r0
.L_loop_2:
    ldr	r1, =DUELIST_SIZE + Duelist_graveyard
    add	r0, r3, r1
    add	r0, r2, r0
    ldrb	r4, [r0, #0]
    add	r2, #1
    mov	r9, r2
    cmp	r4, #255
    beq	.L_skip_3
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #7
    ldr	r0, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    ldr	r3, =card_stats
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_skip_3
    mov	r1, sp
    add	r0, r1, r7
    ldrb	r1, [r0, #0]
    add	r0, r4, #0
    bl	CardHasAttribute
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_3
    movs	r2, #0
    movs	r3, #0
    ldrb	r0, [r6, #3]
    lsl	r1, r0, #25
    lsr	r0, r1, #28
    cmp	r2, r0
    bge	.L_skip_4
    add	r5, r1, #0
    add	r1, r6, #4
.L_loop:
    ldrb	r0, [r1, #0]
    cmp	r0, r4
    bne	.L_skip_5
    movs	r2, #1
.L_skip_5:
    add	r1, #2
    add	r3, #1
    lsr	r0, r5, #28
    cmp	r3, r0
    bge	.L_skip_4
    cmp	r2, #0
    beq	.L_loop
.L_skip_4:
    cmp	r2, #0
    bne	.L_skip_3
    movs	r1, #224
    lsl	r1, r1, #4
    add	r0, r1, #0
    orr	r4, r0
    mov	r3, sl
    strh	r4, [r3, #0]
    ldrb	r2, [r6, #3]
    lsl	r0, r2, #25
    lsr	r0, r0, #28
    add	r0, #1
    movs	r1, #15
    and	r0, r1
    lsl	r0, r0, #3
    movs	r3, #121
    neg	r3, r3
    add	r1, r3, #0
    and	r2, r1
    orr	r2, r0
    strb	r2, [r6, #3]
    movs	r0, #1
    mov	r8, r0
.L_skip_3:
    mov	r2, r9
    ldr	r3, =Duelist
    ldr	r1, =DUELIST_SIZE + Duelist_deck_count
    add	r0, r3, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r2, r0
    bge	.L_skip_2
    mov	r0, r8
    cmp	r0, #0
    beq	.L_loop_2
.L_skip_2:
    ldr	r7, [sp, #8]
    ldr	r1, [sp, #4]
    cmp	r7, r1
    blt	.L_loop_3
.L_skip:
    ldrb	r6, [r6, #3]
    lsl	r0, r6, #25
    lsr	r0, r0, #28
    ldr	r3, [sp, #4]
    cmp	r0, r3
    blt	.L_skip_6
    movs	r0, #1
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    movs	r0, #0
.L_skip_7:
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
