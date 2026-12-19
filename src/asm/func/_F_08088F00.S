.file "_F_08088F00.S"
.thumb
F_08088F00:
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    movs	r5, #1
    ldr	r1, =CardListParams
    ldrh	r2, [r1, #8]
    lsl	r0, r2, #20
    lsr	r0, r0, #20
    add	r6, r1, #0
    cmp	r0, #5
    bne	.L_skip
    ldr	r3, =PlayerDuelData
    ldr	r2, [r4, #0]
    lsl	r2, r2, #13
    lsr	r2, r2, #24
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r3
    add	r0, #49
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r5, r0, #28
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, [r6, #0]
    ldr	r1, =CardListParams_unk_0_11_MASK
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #4
    cmp	r0, r1
    beq	.L_return
.L_skip_2:
    ldr	r0, [r4, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #30
    cmp	r0, #0
    beq	.L_skip_3
    movs	r0, #25
    neg	r0, r0
    ldrb	r1, [r4, #2]
    and	r0, r1
    strb	r0, [r4, #2]
    ldr	r3, =CardListParams
    ldrh	r2, [r3, #0]
    lsl	r1, r2, #21
    lsr	r0, r1, #22
    cmp	r0, r5
    bcc	.L_skip_4
    sub	r0, r0, r5
    ldr	r4, =0x000003FF
    add	r1, r4, #0
    and	r0, r1
    lsl	r0, r0, #1
    ldr	r1, =0xFFFFF801
    and	r1, r2
    orr	r1, r0
    strh	r1, [r3, #0]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldr	r0, =0xFFFFF801
    and	r0, r2
    strh	r0, [r3, #0]
.L_skip_5:
    movs	r0, #2
    bl	F_080E6D88
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldrh	r3, [r6, #0]
    lsl	r2, r3, #21
    ldr	r0, [r6, #0]
    lsl	r0, r0, #11
    lsr	r1, r2, #22
    lsr	r0, r0, #22
    cmp	r1, r0
    bcc	.L_skip_7
    movs	r0, #3
    bl	F_080E6D88
    b	.L_return
.L_skip_7:
    movs	r0, #25
    neg	r0, r0
    ldrb	r1, [r4, #2]
    and	r0, r1
    movs	r1, #8
    orr	r0, r1
    strb	r0, [r4, #2]
    lsr	r1, r2, #22
    add	r1, r5, r1
    ldr	r2, =0x000003FF
    add	r0, r2, #0
    and	r1, r0
    lsl	r1, r1, #1
    ldr	r0, =0xFFFFF801
    and	r0, r3
    orr	r0, r1
    strh	r0, [r6, #0]
    movs	r0, #1
    bl	F_080E6D88
.L_skip_6:
    ldr	r1, =CardListParams
    ldr	r0, =0x000007FE
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_8
    ldr	r0, =VRAM + 0x1800
    movs	r1, #160
    lsl	r1, r1, #3
    bl	FastClearMemory
.L_skip_8:
    bl	F_08088D88
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
