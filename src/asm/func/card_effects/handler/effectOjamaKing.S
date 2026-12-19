.file "effectOjamaKing.S"
.thumb
EffectOjamaKing:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldrb	r1, [r5, #8]
    lsl	r0, r1, #28
    movs	r7, #0
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =PlayerDuelData
    mov	r8, r0
.L_loop:
    add	r0, r5, #0
    add	r0, #9
    add	r6, r0, r7
    ldrb	r1, [r6, #0]
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r2, r0, #31
    movs	r3, #127
    and	r3, r1
    movs	r0, #11
    mul	r0, r2
    add	r0, r3, r0
    ldr	r1, =TargetSelect - PlayerDuelData
    add	r1, r8
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #255
    bne	.L_skip_2
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r0, r8
    ldr	r1, =0x00002AEA
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    asr	r0, r3
    movs	r4, #1
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_2
    add	r0, r4, #0
    ldrb	r1, [r5, #0]
    and	r0, r1
    movs	r2, #35
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r2, =0x00008023
.L_skip_3:
    ldrb	r1, [r6, #0]
    add	r0, r2, #0
    movs	r2, #1
    bl	DrawDialogueNumber
    add	r0, r4, #0
    ldrb	r1, [r5, #0]
    and	r0, r1
    movs	r3, #75
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r3, =0x0000804B
.L_skip_4:
    ldrh	r0, [r5, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    ldrb	r2, [r6, #0]
    add	r0, r3, #0
    movs	r3, #3
    bl	DrawDialogueText
.L_skip_2:
    add	r7, #1
    ldrb	r1, [r5, #8]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    cmp	r7, r0
    blt	.L_loop
.L_skip:
    movs	r0, #0
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
