.file "effectCopycat.S"
.thumb
EffectCopycat:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r4, r0, #0
    movs	r0, #0
    mov	r9, r0
    movs	r5, #15
    ldrb	r1, [r4, #8]
    and	r5, r1
    cmp	r5, #1
    bne	.L_skip
    ldr	r2, =PlayerDuelData
    mov	r8, r2
    ldrh	r0, [r4, #0]
    lsl	r3, r0, #23
    lsr	r1, r3, #24
    movs	r2, #127
    mov	ip, r2
    mov	r0, ip
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    movs	r6, #128
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r8
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip
    add	r1, r2, #0
    mov	r0, ip
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r8
    ldr	r2, [r1, #48]
    lsl	r2, r2, #12
    lsr	r2, r2, #24
    ldrb	r0, [r4, #0]
    lsl	r1, r0, #31
    lsr	r1, r1, #31
    add	r0, r5, #0
    and	r0, r1
    lsl	r0, r0, #7
    and	r0, r6
    cmp	r2, r0
    bne	.L_skip
    ldrb	r0, [r4, #9]
    add	r6, r0, #0
    add	r0, r4, #0
    add	r1, r6, #0
    bl	CanTargetOpponentFaceUp
    cmp	r0, #0
    beq	.L_skip
    ldrb	r1, [r4, #0]
    and	r5, r1
    movs	r0, #62
    cmp	r5, #0
    beq	.L_skip_2
    ldr	r0, =0x0000803E
.L_skip_2:
    ldrh	r2, [r4, #0]
    lsl	r1, r2, #23
    lsr	r1, r1, #24
    add	r2, r6, #0
    bl	DrawDialogueNumber
    movs	r0, #1
    mov	r9, r0
.L_skip:
    mov	r1, r9
    cmp	r1, #0
    bne	.L_skip_3
    movs	r0, #1
    ldrb	r2, [r4, #0]
    and	r0, r2
    movs	r2, #62
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r2, =0x0000803E
.L_skip_4:
    ldrh	r0, [r4, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    add	r0, r2, #0
    movs	r2, #255
    bl	DrawDialogueNumber
.L_skip_3:
    movs	r0, #1
    ldrb	r1, [r4, #0]
    and	r0, r1
    movs	r2, #1
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r2, =0x00008001
.L_skip_5:
    ldrh	r4, [r4, #0]
    lsl	r1, r4, #23
    lsr	r1, r1, #24
    add	r0, r2, #0
    bl	F_08022084
    movs	r0, #0
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
