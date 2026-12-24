.file "showExodiaAttack.S"
.thumb
ShowExodiaAttack:
    push	{r4, r5, r6, lr}
    sub	sp, #8
    ldr	r1, =SpecialWinScreen
    ldr	r0, [r1, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r6, r1, #0
    cmp	r0, #5
    bls	.L_skip
    b	.L_skip_2
.L_skip:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
.L_case:
    ldrh	r3, [r6, #2]
    lsl	r2, r3, #20
    lsr	r0, r2, #24
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #4
    ldr	r5, =0xFFFFF00F
    add	r4, r5, #0
    and	r4, r3
    orr	r4, r0
    strh	r4, [r6, #2]
    lsr	r2, r2, #24
    cmp	r2, #1
    bhi	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FBFF
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, =REG_BG3CNT
    ldr	r2, =0x00005B81
    add	r0, r2, #0
    strh	r0, [r1, #0]
    and	r4, r5
    strh	r4, [r6, #2]
    ldr	r2, [r6, #0]
    lsl	r1, r2, #12
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #12
    ldr	r0, =0xFFF00FFF
    and	r0, r2
    orr	r0, r1
    str	r0, [r6, #0]
    b	.L_skip_4
    .ltorg
.L_case_2:
    .hword 0x8873
    lsl	r2, r3, #20
    lsr	r0, r2, #24
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #4
    ldr	r5, =0xFFFFF00F
    add	r4, r5, #0
    and	r4, r3
    orr	r4, r0
    strh	r4, [r6, #2]
    lsr	r2, r2, #24
    cmp	r2, #1
.L_loop:
    bls	.L_skip_4
    ldr	r1, =REG_BG0HOFS
    movs	r2, #128
    lsl	r2, r2, #1
    add	r0, r2, #0
    strh	r0, [r1, #0]
    and	r4, r5
    strh	r4, [r6, #2]
    ldr	r2, [r6, #0]
    lsl	r1, r2, #12
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #12
    ldr	r0, =0xFFF00FFF
    and	r0, r2
    orr	r0, r1
    str	r0, [r6, #0]
    b	.L_skip_4
    .ltorg
.L_case_3:
    .hword 0x8873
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
    strh	r1, [r6, #2]
    lsr	r2, r2, #24
    cmp	r2, #1
    bls	.L_skip_4
    and	r1, r4
    strh	r1, [r6, #2]
    ldr	r2, [r6, #0]
    lsl	r1, r2, #12
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #12
    ldr	r0, =0xFFF00FFF
    and	r0, r2
    orr	r0, r1
    str	r0, [r6, #0]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    .hword 0x4B0C
    movs	r4, #0
    str	r4, [sp, #0]
    movs	r0, #27
    str	r0, [sp, #4]
    movs	r0, #0
    movs	r1, #0
    movs	r2, #2
    bl	ShowExodiaPicture
    ldr	r0, =REG_BG0HOFS
    strh	r4, [r0, #0]
    ldr	r3, =SpecialWinScreen
    ldr	r2, [r3, #0]
    lsl	r1, r2, #12
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #12
    ldr	r0, =0xFFF00FFF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
.L_skip_4:
    movs	r0, #0
    b	.L_skip_5
    .word fx_exodia_attack_1
    .ltorg
.L_case_5:
    .hword 0x8873
    lsl	r2, r3, #20
    lsr	r1, r2, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r5, =0xFFFFF00F
    add	r0, r5, #0
    and	r0, r3
    orr	r0, r1
    strh	r0, [r6, #2]
    lsr	r2, r2, #24
    cmp	r2, #5
    bls	.L_skip_4
    ldr	r3, =fx_exodia_attack_2
    movs	r4, #0
    str	r4, [sp, #0]
    movs	r0, #30
    str	r0, [sp, #4]
    movs	r0, #0
    movs	r1, #0
    movs	r2, #2
    bl	ShowExodiaPicture
    add	r0, r5, #0
    ldrh	r1, [r6, #2]
    and	r0, r1
    strh	r0, [r6, #2]
    ldr	r2, [r6, #0]
    lsl	r1, r2, #12
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #12
.L_loop_2:
    ldr	r0, =0xFFF00FFF
    and	r0, r2
    orr	r0, r1
    str	r0, [r6, #0]
    ldr	r1, =REG_BLDCNT
    movs	r0, #191
    strh	r0, [r1, #0]
    ldr	r0, =REG_BLDY
    strh	r4, [r0, #0]
    b	.L_skip_4
    .ltorg
.L_case_6:
    ldr	r4, =SpecialWinScreen
    ldrh	r0, [r4, #2]
    lsl	r2, r0, #20
    lsr	r0, r2, #24
    movs	r1, #7
    and	r0, r1
    cmp	r0, #7
    bne	.L_skip_6
    lsr	r0, r2, #24
    movs	r1, #15
    and	r0, r1
    cmp	r0, #15
    bne	.L_skip_7
    ldr	r2, =fx_exodia_attack_2
    movs	r0, #30
    str	r0, [sp, #0]
    movs	r0, #0
    movs	r1, #2
    movs	r3, #0
    bl	F_08083558
    ldrh	r4, [r4, #2]
    lsr	r0, r4, #4
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    movs	r1, #31
    and	r0, r1
    movs	r1, #2
    cmp	r0, #31
    bne	.L_skip_8
    movs	r1, #254
.L_skip_8:
    ldr	r0, =REG_BG0VOFS
    strh	r1, [r0, #0]
    b	.L_skip_6
    .ltorg
.L_skip_7:
    ldr	r2, =fx_exodia_attack_1
    movs	r0, #27
    str	r0, [sp, #0]
    movs	r0, #0
    movs	r1, #2
    movs	r3, #0
    bl	F_08083558
    ldr	r1, =REG_BG0VOFS
    movs	r0, #0
    strh	r0, [r1, #0]
.L_skip_6:
    ldr	r0, =SpecialWinScreen
    ldrh	r1, [r0, #2]
    lsl	r4, r1, #20
    lsr	r3, r4, #24
    add	r1, r3, #4
    add	r6, r0, #0
    asr	r1, r1, #3
    lsr	r0, r1, #1
    lsl	r0, r0, #1
    sub	r1, r1, r0
    cmp	r1, #1
    bne	.L_skip_9
    ldr	r1, =REG_BLDY
    movs	r0, #31
    b	.L_skip_10
    .ltorg
.L_skip_9:
    lsr	r0, r4, #24
    cmp	r0, #49
    bls	.L_skip_11
    ldr	r0, =REG_BLDY
    lsr	r1, r4, #24
    sub	r1, #50
    lsr	r2, r1, #31
    add	r1, r1, r2
    asr	r1, r1, #1
    strh	r1, [r0, #0]
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    ldr	r1, =REG_BLDY
    movs	r0, #0
.L_skip_10:
    strh	r0, [r1, #0]
.L_skip_12:
    ldrh	r0, [r6, #2]
    lsl	r2, r0, #20
    lsr	r0, r2, #24
    movs	r1, #1
    and	r0, r1
    cmp	r0, #1
    bne	.L_skip_13
    ldr	r1, =REG_BG0HOFS
    lsr	r0, r2, #25
    strh	r0, [r1, #0]
    add	r1, #12
    strh	r0, [r1, #0]
.L_skip_13:
    ldrh	r2, [r6, #2]
    lsl	r0, r2, #20
    lsr	r0, r0, #24
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #4
    ldr	r3, =0xFFFFF00F
    add	r1, r3, #0
    and	r1, r2
    orr	r1, r0
    strh	r1, [r6, #2]
    lsl	r0, r1, #20
    lsr	r0, r0, #24
    cmp	r0, #111
    bhi	.L_skip_14
    b	.L_skip_4
.L_skip_14:
    and	r1, r3
    strh	r1, [r6, #2]
    ldr	r2, [r6, #0]
    lsl	r1, r2, #12
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #12
    ldr	r0, =0xFFF00FFF
    and	r0, r2
    orr	r0, r1
    str	r0, [r6, #0]
    b	.L_skip_4
    .ltorg
.L_skip_2:
    movs	r0, #1
.L_skip_5:
    add	sp, #8
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
