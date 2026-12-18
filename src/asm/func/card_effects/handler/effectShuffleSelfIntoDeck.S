.file "effectShuffleSelfIntoDeck.S"
.thumb
EffectShuffleSelfIntoDeck:
@ name: low confidence, shared by Outstanding Dog Marron; Roc from the Valley of Haze
    push	{r4, r5, r6, r7, lr}
    ldr	r4, =0xFFFFFE00
    add	sp, r4
    add	r7, r0, #0
    movs	r0, #30
    ldrb	r1, [r7, #1]
    and	r0, r1
    cmp	r0, #8
    bne	.L_skip_6
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r1, [r7, #0]
    lsl	r4, r1, #23
    lsr	r1, r4, #24
    ldr	r6, =PlayerDuelData
    add	r3, r1, #0
    movs	r2, #127
    and	r2, r3
    lsl	r3, r2, #2
    add	r3, r3, r2
    lsl	r3, r3, #4
    add	r4, r1, #0
    movs	r5, #128
    add	r2, r5, #0
    and	r2, r4
    lsl	r2, r2, #16
    lsr	r2, r2, #23
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mul	r2, r4
    add	r3, r3, r2
    add	r3, r3, r6
    ldrh	r3, [r3, #36]
    lsl	r3, r3, #17
    lsr	r3, r3, #17
    movs	r2, #1
    bl	F_0801859C
    ldrh	r7, [r7, #0]
    lsl	r0, r7, #23
    lsr	r0, r0, #24
    and	r5, r0
    movs	r0, #36
    cmp	r5, #0
    beq	.L_skip_7
    ldr	r0, =0x00008024
.L_skip_7:
    bl	F_080220D4
.L_skip_6:
    movs	r0, #0
    movs	r3, #128
    lsl	r3, r3, #2
    add	sp, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
