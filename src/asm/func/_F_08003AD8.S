.file "_F_08003AD8.S"
.thumb
F_08003AD8:
    push	{r4, lr}
    sub	sp, #260
    bl	F_0800263C
    ldr	r1, =UnkRam_0200A240
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    bl	CheckDuelPhaseValid
    cmp	r0, #0
    beq	.L_skip
    bl	F_08002468
.L_skip:
    ldr	r4, =UnkRam_0200A240
    movs	r0, #2
    ldrb	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_2
    ldr	r0, [r4, #0]
    lsl	r0, r0, #15
    lsr	r0, r0, #18
    ldrh	r1, [r4, #12]
    ldrh	r2, [r4, #16]
    bl	F_08002E18
    bl	F_080030A8
    ldr	r0, [r4, #0]
    lsl	r0, r0, #15
    lsr	r0, r0, #18
    bl	F_0800360C
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #192
    lsl	r0, r0, #19
    ldr	r2, [r4, #0]
    lsl	r2, r2, #15
    lsr	r2, r2, #18
    movs	r1, #16
    str	r1, [sp, #0]
    movs	r1, #130
    movs	r3, #2
    bl	F_08002334
    bl	F_080030A8
    ldr	r0, [r4, #0]
    lsl	r0, r0, #15
    lsr	r0, r0, #18
    add	r1, sp, #4
    bl	FormatSpecialSummonDescription
    add	r0, sp, #4
    bl	F_08003588
.L_skip_3:
    add	sp, #260
    pop	{r4}
    pop	{r0}
    bx	r0
