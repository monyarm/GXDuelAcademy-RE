.file "_F_08042CCC.S"
.thumb
    push	{lr}
    add	r1, r0, #0
    movs	r0, #8
    ldrb	r2, [r1, #2]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #15
    ldrb	r2, [r1, #8]
    and	r0, r2
    cmp	r0, #1
    bne	.L_skip
    ldrb	r0, [r1, #9]
    movs	r1, #0
    bl	F_0800E874
.L_skip:
    movs	r0, #0
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r4, r0, #0
    add	r5, r1, #0
    movs	r0, #8
    ldrb	r1, [r4, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    ldr	r0, =EffectContext
    ldr	r3, =0x000007C6
    add	r2, r0, r3
    ldrb	r1, [r2, #0]
    add	r0, r1, #0
    cmp	r0, #127
    beq	.L_skip_4
    cmp	r0, #127
    bgt	.L_skip_5
    cmp	r0, #126
    beq	.L_skip_6
    b	.L_skip_3
    .ltorg
.L_skip_5:
    cmp	r0, #128
    beq	.L_skip_7
    b	.L_skip_3
.L_skip_7:
    ldr	r2, =PlayerDuelData
    ldrb	r4, [r4, #0]
    lsl	r3, r4, #31
    lsr	r0, r3, #31
    movs	r4, #1
    sub	r0, r4, r0
    ldr	r1, =0x00002B08
    mul	r1, r0
    add	r1, r1, r2
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #0
    bne	.L_skip_8
    movs	r0, #126
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    lsr	r0, r3, #31
    sub	r0, r4, r0
    movs	r1, #26
    movs	r2, #0
    movs	r3, #0
    bl	F_08026970
    movs	r0, #127
    b	.L_return
.L_skip_4:
    ldr	r0, =PlayerDuelData
    ldr	r3, =0x00005656
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_3
    sub	r0, r1, #1
    strb	r0, [r2, #0]
.L_skip_6:
    cmp	r5, #0
    beq	.L_skip_3
    ldr	r3, =card_stats
    ldr	r0, =PlayerDuelData
    mov	r9, r0
    ldrh	r1, [r5, #0]
    lsl	r2, r1, #23
    lsr	r1, r2, #24
    movs	r6, #127
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    mov	r8, r0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r7, =0x00002B08
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_skip_9
    movs	r0, #1
    ldrb	r1, [r4, #0]
    and	r0, r1
    movs	r1, #80
    cmp	r0, #0
    beq	.L_skip_10
    ldr	r1, =0x00008050
.L_skip_10:
    add	r0, r1, #0
    movs	r1, #1
    movs	r2, #0
    bl	DrawDialogueNumber
    ldrh	r5, [r5, #0]
    lsl	r3, r5, #23
    lsr	r1, r3, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    mov	r0, r8
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r9
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r6, #0
    and	r0, r1
    cmp	r0, #10
    bhi	.L_skip_9
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    add	r1, r2, #0
    ldrh	r4, [r4, #0]
    lsl	r2, r4, #23
    lsr	r2, r2, #24
    bl	F_080184C0
.L_skip_9:
    movs	r0, #100
    b	.L_return
    .ltorg
.L_skip_3:
    movs	r0, #0
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, lr}
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r2, [r4, #2]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_11
    add	r0, r4, #0
    bl	F_080341C4
    cmp	r0, #0
    beq	.L_skip_11
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r1, [r4, #4]
    movs	r2, #1
    movs	r3, #0
    bl	F_0801A36C
.L_skip_11:
    movs	r0, #0
    pop	{r4}
    pop	{r1}
    bx	r1
