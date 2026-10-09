.file "_F_08042598.S"
.thumb
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r1, [r4, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, [r4, #0]
    ldr	r1, =0x0007FE00
    and	r0, r1
    movs	r1, #152
    lsl	r1, r1, #7
    cmp	r0, r1
    bne	.L_skip_2
    ldr	r5, =PlayerDuelData
    ldrh	r4, [r4, #0]
    lsl	r2, r4, #23
    lsr	r1, r2, #24
    movs	r3, #127
    add	r0, r3, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r6, #128
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r4, =0x00002B08
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r5
    add	r1, #60
    ldrb	r2, [r1, #0]
    add	r0, r2, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    and	r2, r6
    lsl	r2, r2, #16
    lsr	r2, r2, #23
    add	r0, r2, #0
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r5
    ldr	r0, [r1, #48]
    lsl	r1, r0, #12
    lsr	r0, r1, #24
    and	r3, r0
    cmp	r3, #5
    beq	.L_skip_3
    cmp	r3, #10
    bne	.L_skip
.L_skip_3:
    lsr	r1, r1, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    movs	r1, #250
    lsl	r1, r1, #1
    bl	F_0801ABF0
    b	.L_skip
    .ltorg
.L_skip_2:
    movs	r5, #15
    ldrb	r2, [r4, #8]
    and	r5, r2
    cmp	r5, #1
    bne	.L_skip
    ldrb	r1, [r4, #9]
    add	r0, r4, #0
    bl	F_0802AABC
    cmp	r0, #0
    beq	.L_skip_4
    ldrb	r0, [r4, #0]
    and	r5, r0
    movs	r0, #74
    cmp	r5, #0
    beq	.L_skip_5
    ldr	r0, =0x0000804A
.L_skip_5:
    ldrh	r2, [r4, #0]
    lsl	r1, r2, #23
    lsr	r1, r1, #24
    ldrb	r2, [r4, #9]
    movs	r3, #3
    bl	DrawDialogueText
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    bl	CleanupCardActions
    ldrh	r0, [r4, #0]
    lsl	r2, r0, #23
    lsr	r0, r2, #24
    ldrb	r4, [r4, #0]
    lsl	r1, r4, #31
    lsr	r1, r1, #31
    and	r5, r1
    lsl	r1, r5, #15
    movs	r3, #65
    orr	r1, r3
    add	r2, r0, #0
    bl	SendCardToGraveyard
    bl	ProcessCardActions
.L_skip:
    movs	r0, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, lr}
    add	r2, r0, #0
    add	r3, r1, #0
    movs	r0, #8
    ldrb	r1, [r2, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_6
    ldr	r0, [r2, #0]
    ldr	r1, =0x0007FE00
    and	r0, r1
    movs	r1, #152
    lsl	r1, r1, #7
    cmp	r0, r1
    beq	.L_skip_7
    add	r0, r2, #0
    add	r1, r3, #0
    bl	CardEffectHandlerCommon33cards
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .ltorg
.L_skip_7:
    ldr	r6, =PlayerDuelData
    ldrh	r2, [r2, #0]
    lsl	r3, r2, #23
    lsr	r1, r3, #24
    movs	r5, #127
    add	r0, r5, #0
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    add	r3, r1, #0
    movs	r0, #128
    add	r1, r0, #0
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r4, =0x00002B08
    mul	r1, r4
    add	r2, r2, r1
    add	r2, r2, r6
    add	r2, #60
    ldrb	r3, [r2, #0]
    add	r1, r3, #0
    and	r1, r5
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    and	r3, r0
    lsl	r3, r3, #16
    lsr	r3, r3, #23
    add	r1, r3, #0
    mul	r1, r4
    add	r2, r2, r1
    add	r2, r2, r6
    ldr	r1, [r2, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    movs	r1, #250
    lsl	r1, r1, #1
    bl	F_0801ABF0
.L_skip_6:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .ltorg
