.file "effectMispolymerization.S"
.thumb
EffectMispolymerization:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    sub	sp, #4
    add	r7, r0, #0
    movs	r0, #8
    ldrb	r1, [r7, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    bl	CleanupCardActions
    movs	r3, #0
    ldr	r0, =PlayerDuelData
    mov	r9, r0
.L_loop_2:
    movs	r6, #0
    add	r1, r3, #1
    mov	r8, r1
.L_loop:
    movs	r0, #11
    mul	r0, r3
    add	r0, r6, r0
    ldr	r1, =TargetSelect - PlayerDuelData
    add	r1, r9
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    cmp	r5, #255
    beq	.L_skip_2
    movs	r1, #127
    and	r1, r5
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r5, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    mov	r1, r9
    add	r4, r0, r1
    ldrh	r1, [r4, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    str	r3, [sp, #0]
    bl	F_080DD52C
    ldr	r3, [sp, #0]
    cmp	r0, #0
    beq	.L_skip_2
    add	r0, r4, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_2
    ldrb	r0, [r7, #0]
    lsl	r1, r0, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r0, #16
    orr	r1, r0
    ldrh	r0, [r7, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r5, #0
    bl	SendCardToGraveyard
    ldr	r3, [sp, #0]
.L_skip_2:
    add	r6, #1
    cmp	r6, #4
    ble	.L_loop
    mov	r3, r8
    cmp	r3, #1
    ble	.L_loop_2
    bl	ProcessCardActions
.L_skip:
    movs	r0, #0
    add	sp, #4
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
