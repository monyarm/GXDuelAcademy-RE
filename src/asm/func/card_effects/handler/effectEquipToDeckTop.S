.file "effectEquipToDeckTop.S"
.thumb
EffectEquipToDeckTop:
@ name: low confidence, shared by Horn of the Unicorn; Sword of Deep-Seated
    push	{r4, r5, lr}
    ldr	r4, =0xFFFFFE00
    add	sp, r4
    add	r2, r0, #0
    movs	r0, #30
    ldrb	r3, [r2, #1]
    and	r0, r3
    cmp	r0, #8
    bne	.L_skip
    ldrb	r1, [r2, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r2, [r2, #0]
    lsl	r4, r2, #23
    lsr	r1, r4, #24
    ldr	r5, =PlayerDuelData
    add	r3, r1, #0
    movs	r2, #127
    and	r2, r3
    lsl	r3, r2, #2
    add	r3, r3, r2
    lsl	r3, r3, #4
    add	r4, r1, #0
    movs	r2, #128
    and	r2, r4
    lsl	r2, r2, #16
    lsr	r2, r2, #23
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mul	r2, r4
    add	r3, r3, r2
    add	r3, r3, r5
    ldrh	r3, [r3, #36]
    lsl	r3, r3, #17
    lsr	r3, r3, #17
    movs	r2, #1
    bl	F_0801859C
    movs	r0, #0
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    add	r0, r2, #0
    bl	EffectEquip
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_skip_2:
    movs	r3, #128
    lsl	r3, r3, #2
    add	sp, r3
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
