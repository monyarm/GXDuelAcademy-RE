.file "conditionOncePerTurn.S"
.thumb
ConditionOncePerTurn:
@ name: low confidence, shared by #4435; Abare Ushioni; B.E.S. Crystal Core; Barrel Dragon; Blowback Dragon; Dark Master - Zorc
    push	{lr}
    add	r2, r0, #0
    ldr	r0, =PlayerDuelData
    ldr	r1, =UnkRam_0202787E - PlayerDuelData
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #30
    ldrb	r3, [r2, #0]
    lsl	r0, r3, #31
    lsr	r1, r1, #31
    lsr	r0, r0, #31
    cmp	r1, r0
    bne	.L_skip
    ldrh	r2, [r2, #0]
    lsl	r0, r2, #23
    lsr	r0, r0, #24
    movs	r1, #14
    bl	F_0800E158
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
