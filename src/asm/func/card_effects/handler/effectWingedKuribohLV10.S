.file "effectWingedKuribohLV10.S"
.thumb
EffectWingedKuribohLV10:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r6, r0, #0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_5
    bl	CleanupCardActions
    movs	r2, #0
    mov	r9, r2
    movs	r5, #0
    ldr	r7, =PlayerDuelData
    movs	r0, #1
    mov	r8, r0
.L_loop:
    ldrb	r1, [r6, #0]
    lsl	r3, r1, #31
    lsr	r0, r3, #31
    mov	r2, r8
    sub	r0, r2, r0
    movs	r1, #11
    mul	r0, r1
    add	r0, r5, r0
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_6
    movs	r1, #127
    and	r1, r4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r4, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r7
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    cmp	r0, #0
    blt	.L_skip_6
    lsr	r0, r3, #31
    mov	r1, r8
    and	r1, r0
    lsl	r1, r1, #15
    movs	r0, #65
    orr	r1, r0
    ldrh	r0, [r6, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r4, #0
    bl	SendCardToGraveyard
    add	r0, r4, #0
    bl	F_080122EC
    add	r9, r0
.L_skip_6:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop
    bl	ProcessCardActions
    ldrb	r6, [r6, #0]
    lsl	r1, r6, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    mov	r1, r9
    bl	F_0801ABF0
.L_skip_5:
    movs	r0, #0
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
