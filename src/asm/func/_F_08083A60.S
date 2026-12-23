.file "_F_08083A60.S"
.thumb
F_08083A60:
    push	{r4, r5, r6, lr}
    sub	sp, #8
    ldr	r5, =SpecialWinScreen
    ldr	r0, [r5, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r0, #2
    beq	.L_skip_5
    cmp	r0, #3
    beq	.L_skip_6
    b	.L_skip_4
.L_skip_3:
    ldr	r3, =REG_WIN0V
    ldrh	r4, [r5, #2]
    lsl	r2, r4, #20
    lsr	r1, r2, #25
    movs	r0, #160
    sub	r0, r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    lsl	r1, r1, #8
    orr	r0, r1
    strh	r0, [r3, #0]
    lsr	r0, r2, #24
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #4
    ldr	r3, =0xFFFFF00F
    add	r1, r3, #0
    and	r1, r4
    orr	r1, r0
    strh	r1, [r5, #2]
    lsr	r2, r2, #24
    cmp	r2, #16
    bls	.L_skip_7
    and	r1, r3
    strh	r1, [r5, #2]
    b	.L_skip_8
    .ltorg
.L_skip:
    ldr	r4, =sine_table
    ldrh	r0, [r5, #2]
    lsl	r6, r0, #20
    lsr	r0, r6, #24
    lsl	r0, r0, #4
    movs	r1, #56
    bl	__divsi3
    lsl	r0, r0, #1
    add	r0, r0, r4
    ldrh	r2, [r0, #0]
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #3
    asr	r4, r1, #8
    lsr	r0, r6, #24
    movs	r1, #3
    bl	__umodsi3
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_9
    movs	r0, #1
    bl	FadeInFromWhite
.L_skip_9:
    ldr	r1, =REG_BG0HOFS
    ldrh	r3, [r5, #2]
    lsl	r2, r3, #20
    lsr	r0, r2, #25
    strh	r0, [r1, #0]
    ldr	r0, =REG_BG0VOFS
    strh	r4, [r0, #0]
    lsr	r0, r2, #24
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #4
    ldr	r4, =0xFFFFF00F
    add	r1, r4, #0
    and	r1, r3
    orr	r1, r0
    strh	r1, [r5, #2]
    lsr	r2, r2, #24
    cmp	r2, #111
    bls	.L_skip_7
    and	r1, r4
    strh	r1, [r5, #2]
    b	.L_skip_8
    .ltorg
.L_skip_5:
    ldrh	r3, [r5, #2]
    lsl	r2, r3, #20
    lsr	r0, r2, #24
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #4
    ldr	r4, =0xFFFFF00F
    add	r1, r4, #0
    and	r1, r3
    orr	r1, r0
    strh	r1, [r5, #2]
    lsr	r2, r2, #24
    cmp	r2, #31
    bls	.L_skip_7
    and	r1, r4
    strh	r1, [r5, #2]
    b	.L_skip_8
    .ltorg
.L_skip_6:
    ldr	r3, =scene_exodia_blast
    movs	r0, #0
    str	r0, [sp, #0]
    movs	r0, #30
    str	r0, [sp, #4]
    movs	r0, #0
    movs	r1, #0
    movs	r2, #2
    bl	F_08083080
    bl	BgResetOffsets
.L_skip_8:
    ldr	r2, [r5, #0]
    lsl	r1, r2, #12
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #12
    ldr	r0, =0xFFF00FFF
    and	r0, r2
    orr	r0, r1
    str	r0, [r5, #0]
.L_skip_7:
    movs	r0, #0
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r0, #1
.L_skip_10:
    add	sp, #8
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
