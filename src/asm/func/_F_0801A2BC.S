.file "_F_0801A2BC.S"
.thumb
F_0801A2BC:
    push	{r4, r5, r6, r7, lr}
    add	r5, r0, #0
    add	r4, r1, #0
    lsl	r2, r2, #16
    lsr	r7, r2, #16
    movs	r0, #58
    cmp	r5, #0
    beq	.L_skip
    ldr	r0, =0x0000803A
.L_skip:
    lsl	r1, r4, #16
    lsr	r1, r1, #16
    movs	r2, #0
    bl	DrawDialogueNumber
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    blt	.L_skip_2
    add	r0, r5, #0
    add	r1, r4, #0
    bl	F_0801AB34
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r1, =UnkRam_0202787E - PlayerDuelData
    add	r0, r3, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    movs	r1, #9
    add	r2, r4, #0
    bl	F_08059478
.L_skip_3:
    movs	r6, #0
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    blt	.L_skip_4
    movs	r6, #1
.L_skip_4:
    add	r0, r5, #0
    add	r1, r4, #0
    add	r2, r6, #0
    add	r3, r7, #0
    bl	F_08019BDC
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
