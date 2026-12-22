.file "_F_08097EE8.S"
.thumb
F_08097EE8:
    push	{r4, r5, lr}
    lsl	r0, r0, #24
    lsr	r3, r0, #24
    ldr	r1, =DuelState
    movs	r0, #16
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r1, =PromptState
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
.L_skip:
    ldr	r2, =DuelFieldState
    movs	r0, #0
    strh	r0, [r2, #6]
    ldr	r0, =0xFFFFFE01
    ldrh	r1, [r2, #2]
    and	r0, r1
    strh	r0, [r2, #2]
    ldr	r0, [r2, #0]
    ldr	r1, =~DuelFieldState_unk_0_9_MASK
    and	r0, r1
    str	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #19
    ldrh	r1, [r3, #0]
    ldr	r0, =0x00009FFF
    and	r0, r1
    strh	r0, [r3, #0]
    ldr	r0, =0x0000FFBF
    ldrh	r3, [r2, #4]
    and	r0, r3
    strh	r0, [r2, #4]
    bl	ClearScreenFade
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r5, =DuelFieldState
    ldr	r0, [r5, #0]
    lsl	r0, r0, #15
    lsr	r0, r0, #24
    add	r4, r5, #0
    cmp	r0, #8
    bls	.L_skip_4
    b	.L_skip_5
.L_skip_4:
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
    .word .L_case_7
    .word .L_case_8
    .word .L_case_9
.L_case:
    movs	r0, #64
    movs	r2, #0
    ldrh	r5, [r4, #4]
    orr	r0, r5
    strh	r0, [r4, #4]
    ldr	r1, =REG_WIN0H
    movs	r0, #240
    strh	r0, [r1, #0]
    add	r1, #4
    ldr	r5, =0x000090A0
    add	r0, r5, #0
    strh	r0, [r1, #0]
    sub	r1, #2
    ldr	r5, =0x000010E8
    add	r0, r5, #0
    strh	r0, [r1, #0]
    add	r1, #4
    ldr	r5, =0x00001878
    add	r0, r5, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r5, =0x00003F3F
    add	r0, r5, #0
    strh	r0, [r1, #0]
    add	r1, #2
    movs	r0, #47
    strh	r0, [r1, #0]
    add	r1, #6
    add	r5, #1
    add	r0, r5, #0
    strh	r0, [r1, #0]
    ldr	r0, =REG_BLDALPHA
    strh	r2, [r0, #0]
    add	r0, #2
    strh	r2, [r0, #0]
    add	r0, r3, #0
    bl	DrawCardArtWithDescription
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #192
    lsl	r3, r3, #7
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_6
.L_case_3:
    ldr	r3, =REG_BLDALPHA
    ldrh	r1, [r4, #6]
    lsl	r2, r1, #2
    lsl	r1, r1, #26
    lsr	r1, r1, #24
    movs	r0, #16
    sub	r0, r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #16
    orr	r1, r0
    strh	r1, [r3, #0]
    ldrh	r0, [r4, #6]
    add	r0, #1
    strh	r0, [r4, #6]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #4
    bhi	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    ldr	r1, =REG_BLDCNT
    movs	r0, #206
    strh	r0, [r1, #0]
    b	.L_skip_9
    .ltorg
.L_case_4:
    ldr	r1, =REG_BLDY
    ldrh	r5, [r4, #6]
    lsl	r0, r5, #1
    strh	r0, [r1, #0]
    ldrh	r0, [r4, #6]
    add	r0, #1
    strh	r0, [r4, #6]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #4
    bls	.L_skip_10
    movs	r0, #0
    strh	r0, [r4, #6]
    ldr	r2, [r4, #0]
    lsl	r1, r2, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =~DuelFieldState_unk_0_9_MASK
    and	r0, r2
    orr	r0, r1
    str	r0, [r4, #0]
.L_skip_10:
    movs	r0, #0
    b	.L_skip_11
    .ltorg
.L_case_5:
    .hword 0xF7FF
    .hword 0xFEAE, 0x0400   @ cdp2	4, 10, cr0, cr14, cr0, {0}
    cmp	r0, #0
    beq	.L_skip_12
    ldr	r2, =DuelFieldState
    ldr	r0, =0xFFFFFE01
    ldrh	r1, [r2, #2]
    and	r0, r1
    strh	r0, [r2, #2]
    ldr	r3, [r2, #0]
    lsl	r1, r3, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =~DuelFieldState_unk_0_9_MASK
    and	r0, r3
    orr	r0, r1
    str	r0, [r2, #0]
    b	.L_skip_12
    .ltorg
.L_case_6:
    .hword 0x4A10
    ldrh	r3, [r4, #6]
    lsl	r1, r3, #1
    movs	r0, #8
    sub	r0, r0, r1
    strh	r0, [r2, #0]
    ldrh	r0, [r4, #6]
    add	r0, #1
    strh	r0, [r4, #6]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #4
    bls	.L_skip_13
    ldr	r1, =REG_BLDCNT
    movs	r5, #253
    lsl	r5, r5, #6
    add	r0, r5, #0
    strh	r0, [r1, #0]
    movs	r0, #0
    strh	r0, [r4, #6]
    ldr	r2, [r4, #0]
    lsl	r1, r2, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =~DuelFieldState_unk_0_9_MASK
    and	r0, r2
    orr	r0, r1
    str	r0, [r4, #0]
.L_skip_13:
    movs	r0, #0
    b	.L_skip_11
    .hword 0x0000
    lsl	r4, r2, #1
    lsl	r0, r0, #16
    .ltorg
.L_case_7:
    .hword 0x4B11
    ldrh	r1, [r4, #6]
    lsl	r2, r1, #2
    movs	r0, #16
    sub	r0, r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    lsl	r1, r1, #26
    lsr	r1, r1, #16
    orr	r0, r1
    strh	r0, [r3, #0]
    ldrh	r0, [r4, #6]
    add	r0, #1
    strh	r0, [r4, #6]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #4
    bls	.L_skip_8
.L_skip_9:
    movs	r0, #0
    strh	r0, [r4, #6]
    ldr	r2, [r4, #0]
    lsl	r1, r2, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =0xFFFE01FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r4, #0]
.L_skip_8:
    movs	r0, #1
.L_skip_11:
    bl	F_08097CBC
.L_skip_12:
    movs	r0, #0
    b	.L_return
    lsl	r2, r2, #1
    lsl	r0, r0, #16
    .ltorg
.L_case_8:
    .hword 0x2280
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x00009FFF
    and	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_9:
    ldr	r0, =0x0000FFBF
    ldrh	r1, [r4, #4]
    and	r0, r1
    strh	r0, [r4, #4]
.L_skip_6:
    ldr	r2, [r4, #0]
    lsl	r1, r2, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =0xFFFE01FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r4, #0]
    b	.L_skip_12
    .ltorg
.L_skip_5:
    .hword 0xF04A
    .ifdef REGION_JP
    .hword 0xF87A, 0x6828
    .else
    .hword 0xF8D8, 0x6828   @ ldr.w	r6, [r8, #2088]	@ 0x828
    .endif
    ldr	r1, =0xFFFE01FF
    and	r0, r1
    str	r0, [r5, #0]
.L_skip_3:
    movs	r0, #1
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
