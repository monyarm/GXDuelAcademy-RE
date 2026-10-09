.file "_F_08046920.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    add	r7, r0, #0
    movs	r0, #8
    ldrb	r2, [r7, #2]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =EffectContext
    ldr	r2, =0x000007C6
    add	r0, r0, r2
    ldrb	r5, [r0, #0]
    cmp	r5, #128
    bne	.L_skip
    add	r0, r7, #0
    bl	F_08032578
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #15
    ldrb	r1, [r7, #8]
    and	r0, r1
    cmp	r0, #1
    bne	.L_skip
    ldrb	r6, [r7, #9]
    ldr	r4, =PlayerDuelData
    movs	r3, #127
    add	r0, r6, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    and	r5, r6
    lsr	r2, r5, #7
    ldr	r0, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #12
    bne	.L_skip
    ldrb	r7, [r7, #0]
    lsl	r0, r7, #31
    lsr	r0, r0, #31
    add	r1, r6, #0
    movs	r2, #1
    movs	r3, #0
    bl	RecordMonsterSet
    movs	r0, #120
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    push	{lr}
    movs	r1, #8
    ldrb	r0, [r0, #2]
    and	r1, r0
    cmp	r1, #0
    bne	.L_skip_2
    ldr	r0, =EffectContext
    ldr	r1, =0x000007C6
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #11
    beq	.L_skip_3
    cmp	r0, #11
    bgt	.L_skip_4
    cmp	r0, #10
    beq	.L_skip_5
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    cmp	r0, #12
    beq	.L_skip_6
    cmp	r0, #128
    bne	.L_skip_2
    movs	r0, #210
    lsl	r0, r0, #16
    bl	F_08009094
    cmp	r0, #0
    beq	.L_skip_7
    movs	r0, #3
    bl	F_080E6D88
.L_skip_7:
    movs	r0, #128
    b	.L_return_2
.L_skip_5:
    bl	F_08009EA0
    cmp	r0, #0
    beq	.L_skip_8
.L_loop:
    movs	r0, #11
    b	.L_return_2
.L_skip_8:
    movs	r0, #10
    b	.L_return_2
.L_skip_3:
    bl	F_08003BDC
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_loop
.L_loop_2:
    movs	r0, #12
    b	.L_return_2
.L_skip_6:
    bl	F_08009E90
    cmp	r0, #0
    beq	.L_loop_2
    movs	r0, #127
    b	.L_return_2
.L_skip_2:
    movs	r0, #0
.L_return_2:
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r1, [r4, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_9
    bl	CleanupCardActions
    ldr	r2, =PlayerDuelData
    mov	r8, r2
    ldrh	r2, [r4, #4]
    movs	r5, #127
    add	r0, r5, #0
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r7, #128
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r6, =0x00002B08
    mul	r0, r6
    add	r1, r1, r0
    add	r1, r8
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r5, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_10
    ldrh	r0, [r4, #4]
    ldrb	r3, [r4, #0]
    lsl	r1, r3, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r2, #65
    orr	r1, r2
    ldrh	r3, [r4, #0]
    lsl	r2, r3, #23
    lsr	r2, r2, #24
    bl	SendCardToGraveyard
.L_skip_10:
    ldrh	r2, [r4, #6]
    add	r0, r5, #0
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r6
    add	r1, r1, r0
    add	r1, r8
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r5, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_11
    ldrh	r0, [r4, #6]
    ldrb	r2, [r4, #0]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r2, #65
    orr	r1, r2
    ldrh	r4, [r4, #0]
    lsl	r2, r4, #23
    lsr	r2, r2, #24
    bl	SendCardToGraveyard
.L_skip_11:
    bl	ProcessCardActions
.L_skip_9:
    movs	r0, #0
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
