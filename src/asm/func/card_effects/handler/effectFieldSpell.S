.file "effectFieldSpell.S"
.thumb
EffectFieldSpell:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    mov	r8, r0
    ldr	r5, =PlayerDuelData
    ldrh	r0, [r0, #0]
    lsl	r3, r0, #23
    lsr	r1, r3, #24
    movs	r4, #127
    add	r0, r4, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    movs	r7, #128
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r6, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r6
    add	r1, r1, r0
    add	r1, r1, r5
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r4, #0
    and	r0, r1
    cmp	r0, #10
    bne	.L_skip
    add	r1, r2, #0
    add	r0, r4, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r6
    add	r1, r1, r0
    add	r1, r1, r5
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip
    bl	CleanupCardActions
    movs	r1, #0
    mov	r9, r1
    mov	sl, r5
.L_loop:
    movs	r0, #11
    mov	r2, r9
    mul	r2, r0
    add	r0, r2, #0
    ldr	r1, =UnkRam_0202786A - PlayerDuelData
    add	r1, sl
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    cmp	r5, #255
    beq	.L_skip_2
    mov	r3, r8
    ldrh	r3, [r3, #0]
    lsl	r6, r3, #23
    lsr	r0, r6, #24
    cmp	r5, r0
    beq	.L_skip_2
    movs	r2, #127
    add	r0, r5, #0
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r4, #128
    lsr	r0, r5, #7
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r7
    add	r1, r1, r0
    add	r1, sl
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_3
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r3, r4, #0
    and	r3, r0
    lsr	r1, r6, #24
    add	r0, r2, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r6, #24
    add	r0, r4, #0
    and	r0, r2
    lsr	r0, r0, #7
    mul	r0, r7
    add	r1, r1, r0
    add	r1, sl
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsr	r3, r3, #7
    and	r4, r0
    lsr	r0, r4, #7
    cmp	r3, r0
    bne	.L_skip_2
.L_skip_3:
    mov	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r0, #65
    orr	r1, r0
    lsr	r2, r6, #24
    add	r0, r5, #0
    bl	SendCardToGraveyard
.L_skip_2:
    movs	r1, #1
    add	r9, r1
    mov	r2, r9
    cmp	r2, #1
    ble	.L_loop
    bl	ProcessCardActions
    movs	r0, #1
    mov	r3, r8
    ldrb	r3, [r3, #0]
    and	r0, r3
    movs	r2, #34
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r2, =0x00008022
.L_skip_4:
    mov	r0, r8
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    add	r0, r2, #0
    bl	F_08022084
.L_skip:
    movs	r0, #0
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
