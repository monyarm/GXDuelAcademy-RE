.file "_F_0802BFA0.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    add	r7, r0, #0
    lsl	r1, r1, #16
    lsr	r5, r1, #16
    ldr	r4, =PlayerDuelData
    movs	r6, #127
    add	r0, r5, #0
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r3, #128
    add	r0, r5, #0
    and	r0, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r2, r1, r4
    ldr	r0, [r2, #48]
    lsl	r1, r0, #12
    lsr	r0, r1, #24
    and	r3, r0
    lsl	r3, r3, #16
    ldrb	r4, [r7, #0]
    lsl	r0, r4, #31
    lsr	r3, r3, #23
    lsr	r0, r0, #31
    cmp	r3, r0
    bne	.L_skip
    lsr	r1, r1, #24
    add	r0, r6, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip
    ldr	r0, =card_number_to_id
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r0
    ldrh	r1, [r1, #0]
    ldr	r0, =0x000016B9
    cmp	r1, r0
    bgt	.L_skip_2
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_3
    ldr	r0, =0x0000117B
    b	.L_skip_4
    .ltorg
.L_skip_2:
    ldr	r0, =0x000017DF
    cmp	r1, r0
    beq	.L_skip_3
    cmp	r1, r0
    bgt	.L_skip_5
    sub	r0, #139
.L_skip_4:
    cmp	r1, r0
    beq	.L_skip_3
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r0, =0x000018BE
    cmp	r1, r0
    bne	.L_skip
.L_skip_3:
    ldrh	r7, [r7, #0]
    lsl	r2, r7, #23
    lsr	r2, r2, #24
    add	r0, r5, #0
    movs	r1, #3
    bl	F_08010814
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    push	{r4, lr}
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldr	r4, =PlayerDuelData
    movs	r3, #127
    add	r0, r1, #0
    and	r0, r3
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =0x00002B08
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r2, r4
    ldr	r0, [r2, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #0
    bne	.L_skip_6
    add	r0, r2, #0
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #20
    bhi	.L_skip_6
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #31
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    movs	r0, #0
.L_return_2:
    pop	{r4}
    pop	{r1}
    bx	r1
