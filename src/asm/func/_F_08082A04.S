.file "_F_08082A04.S"
.thumb
F_08082A04:
    push	{r4, r5, r6, lr}
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r1, =UnkRam_0202B4D0
    ldrh	r2, [r1, #0]
    lsl	r0, r2, #20
    lsr	r0, r0, #24
    add	r6, r1, #0
    cmp	r0, #12
    bls	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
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
    .word .L_case_10
    .word .L_case_11
    .word .L_case_12
    .word .L_case_13
.L_case:
    ldr	r3, [r6, #0]
    lsl	r2, r3, #12
    lsr	r0, r2, #24
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #12
    ldr	r4, =0xFFF00FFF
    add	r1, r4, #0
    and	r1, r3
    orr	r1, r0
    str	r1, [r6, #0]
    lsr	r2, r2, #24
    cmp	r2, #32
    bhi	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    and	r1, r4
    str	r1, [r6, #0]
    ldrh	r2, [r6, #0]
    lsl	r1, r2, #20
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, =0xFFFFF00F
    and	r0, r2
    orr	r0, r1
    strh	r0, [r6, #0]
    b	.L_skip_5
    .ltorg
.L_case_2:
    .hword 0x4C18
    movs	r3, #136
    ldr	r2, =REG_BG2VOFS
    movs	r1, #1
.L_loop:
    ldr	r0, [r4, #0]
    lsr	r0, r0, #12
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    sub	r0, r3, r0
    strh	r0, [r2, #0]
    add	r2, #4
    sub	r1, #1
    cmp	r1, #0
    bge	.L_loop
    ldr	r3, [r6, #0]
    lsl	r2, r3, #12
    lsr	r0, r2, #24
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #12
    ldr	r5, =0xFFF00FFF
    add	r4, r5, #0
    and	r4, r3
    orr	r4, r0
    str	r4, [r6, #0]
    lsr	r2, r2, #24
    cmp	r2, #135
    bhi	.L_skip_6
    b	.L_skip_5
.L_skip_6:
    ldr	r1, =REG_BG2HOFS
    movs	r3, #132
    lsl	r3, r3, #1
    add	r0, r3, #0
    strh	r0, [r1, #0]
    and	r4, r5
    str	r4, [r6, #0]
    ldrh	r2, [r6, #0]
    lsl	r1, r2, #20
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, =0xFFFFF00F
    and	r0, r2
    orr	r0, r1
    strh	r0, [r6, #0]
    b	.L_skip_5
    .hword 0x0000
    push	{r4, r6, r7}
    lsl	r2, r0, #8
    .ltorg
.L_case_3:
    ldr	r4, =UnkRam_0202B4D8
    movs	r1, #252
    lsl	r1, r1, #1
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_7
    b	.L_skip_5
.L_skip_7:
    add	r0, r4, #0
    movs	r1, #1
    movs	r2, #1
    bl	ObjAnimeSetAnim
    add	r2, r4, #0
    sub	r2, #8
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFF00FFF
    and	r0, r1
    str	r0, [r2, #0]
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #20
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, =0xFFFFF00F
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_5
    .ltorg
.L_case_4:
    .hword 0x4C1F
    movs	r1, #252
    lsl	r1, r1, #1
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    sub	r4, #8
    ldr	r0, [r4, #0]
    lsl	r2, r0, #12
    lsr	r0, r2, #24
    movs	r1, #7
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_8
    ldr	r0, =PLTT + 0x60
    lsr	r1, r2, #27
    add	r1, #4
    lsl	r1, r1, #5
    ldr	r2, =bg_final_countdown_pal_0
    add	r1, r1, r2
    movs	r2, #32
    bl	LoadDataInWordChuncks
.L_skip_8:
    ldr	r3, [r4, #0]
    lsl	r2, r3, #12
    lsr	r0, r2, #24
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #12
    ldr	r6, =0xFFF00FFF
    add	r5, r6, #0
    and	r5, r3
    orr	r5, r0
    str	r5, [r4, #0]
    lsr	r2, r2, #24
    cmp	r2, #30
    bhi	.L_skip_9
    b	.L_skip_5
.L_skip_9:
    ldr	r1, =REG_BLDCNT
    ldr	r2, =0x00000C42
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    movs	r3, #128
    lsl	r3, r3, #5
    add	r0, r3, #0
    strh	r0, [r1, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #2
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    and	r5, r6
    str	r5, [r4, #0]
    b	.L_skip_10
    push	{r3, r4, r6, r7}
    lsl	r2, r0, #8
    .ltorg
.L_case_5:
    ldr	r4, =UnkRam_0202B4D8
    movs	r1, #252
    lsl	r1, r1, #1
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    sub	r4, #8
    ldr	r0, [r4, #0]
    lsr	r0, r0, #12
    lsl	r0, r0, #24
    lsr	r0, r0, #27
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_11
    ldr	r1, =REG_BG1HOFS
    movs	r0, #8
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    ldr	r1, =REG_BG1HOFS
    movs	r2, #132
    lsl	r2, r2, #1
    add	r0, r2, #0
.L_skip_12:
    strh	r0, [r1, #0]
    ldr	r4, =REG_BLDALPHA
    ldr	r6, =UnkRam_0202B4D0
    ldr	r5, [r6, #0]
    lsl	r1, r5, #12
    lsr	r2, r1, #26
    add	r3, r2, #0
    movs	r0, #16
    sub	r0, r0, r3
    lsl	r0, r0, #24
    lsr	r0, r0, #16
    orr	r2, r0
    strh	r2, [r4, #0]
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #12
    ldr	r3, =0xFFF00FFF
    add	r2, r3, #0
    and	r2, r5
    orr	r2, r1
    str	r2, [r6, #0]
    lsl	r0, r2, #12
    lsr	r0, r0, #24
    cmp	r0, #63
    bhi	.L_skip_13
    b	.L_skip_5
.L_skip_13:
    and	r2, r3
    str	r2, [r6, #0]
    ldrh	r2, [r6, #0]
    lsl	r1, r2, #20
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, =0xFFFFF00F
    and	r0, r2
    orr	r0, r1
    strh	r0, [r6, #0]
    b	.L_skip_5
    .ltorg
.L_case_6:
    .hword 0x4C19
    movs	r1, #252
    lsl	r1, r1, #1
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    sub	r4, #8
    ldr	r3, [r4, #0]
    lsl	r2, r3, #12
    lsr	r0, r2, #24
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #12
    ldr	r6, =0xFFF00FFF
    add	r5, r6, #0
    and	r5, r3
    orr	r5, r0
    str	r5, [r4, #0]
    lsr	r2, r2, #24
    cmp	r2, #32
    bhi	.L_skip_14
    b	.L_skip_5
.L_skip_14:
    ldr	r1, =REG_WIN0H
    movs	r0, #240
    strh	r0, [r1, #0]
    add	r1, #4
    ldr	r3, =0x000088A0
    add	r0, r3, #0
    strh	r0, [r1, #0]
    add	r1, #4
    movs	r0, #47
    strh	r0, [r1, #0]
    add	r1, #2
    movs	r0, #63
    strh	r0, [r1, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #6
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    and	r5, r6
    str	r5, [r4, #0]
    b	.L_skip_10
    push	{r3, r4, r6, r7}
    lsl	r2, r0, #8
    .ltorg
.L_case_7:
    ldr	r4, =UnkRam_0202B4D8
    add	r5, r4, #0
    sub	r5, #8
    ldr	r1, [r5, #0]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    neg	r1, r1
    movs	r0, #128
    lsl	r0, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #16
    sub	r0, #8
    orr	r1, r0
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    add	r6, r5, #0
    add	r3, r6, #0
    ldr	r2, =REG_BG1VOFS
    movs	r1, #2
.L_loop_2:
    ldr	r0, [r3, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    strh	r0, [r2, #0]
    add	r2, #4
    sub	r1, #1
    cmp	r1, #0
    bge	.L_loop_2
    ldr	r3, [r6, #0]
    lsl	r2, r3, #12
    lsr	r0, r2, #24
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #12
    ldr	r4, =0xFFF00FFF
    add	r1, r4, #0
    and	r1, r3
    orr	r1, r0
    str	r1, [r6, #0]
    lsr	r2, r2, #24
    cmp	r2, #135
    bhi	.L_skip_15
    b	.L_skip_5
.L_skip_15:
    and	r1, r4
    str	r1, [r6, #0]
    ldrh	r2, [r6, #0]
    lsl	r1, r2, #20
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, =0xFFFFF00F
    and	r0, r2
    orr	r0, r1
    strh	r0, [r6, #0]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_8:
    .hword 0x6833
    lsl	r2, r3, #12
    lsr	r0, r2, #24
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #12
    ldr	r5, =0xFFF00FFF
    add	r4, r5, #0
    and	r4, r3
    orr	r4, r0
    str	r4, [r6, #0]
    lsr	r2, r2, #24
    cmp	r2, #32
    bhi	.L_skip_16
    b	.L_skip_5
.L_skip_16:
    ldr	r1, =REG_WIN0H
    movs	r0, #240
    strh	r0, [r1, #0]
    add	r1, #4
    movs	r0, #80
    strh	r0, [r1, #0]
    add	r1, #12
    movs	r2, #253
    lsl	r2, r2, #6
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    movs	r3, #128
    lsl	r3, r3, #5
    add	r0, r3, #0
    strh	r0, [r1, #0]
    and	r4, r5
    str	r4, [r6, #0]
    ldrh	r2, [r6, #0]
    lsl	r1, r2, #20
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, =0xFFFFF00F
    and	r0, r2
    orr	r0, r1
    strh	r0, [r6, #0]
    b	.L_skip_5
    .ltorg
.L_case_9:
    movs	r0, #132
    lsl	r0, r0, #1
    movs	r1, #136
    bl	F_0808277C
    ldr	r4, =UnkRam_0202B4D0
    ldr	r3, [r4, #0]
    lsl	r2, r3, #12
    lsr	r0, r2, #24
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #12
    ldr	r5, =0xFFF00FFF
    add	r1, r5, #0
    and	r1, r3
    orr	r1, r0
    str	r1, [r4, #0]
    lsr	r2, r2, #24
    cmp	r2, #32
    bhi	.L_skip_17
    b	.L_skip_5
.L_skip_17:
    and	r1, r5
    str	r1, [r4, #0]
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_10:
    .hword 0x6830
    lsl	r1, r0, #12
    lsr	r0, r1, #24
    asr	r5, r0, #3
    lsr	r0, r1, #24
    lsl	r0, r0, #1
    movs	r1, #3
    bl	__divsi3
    add	r4, r6, #0
    add	r4, #28
    movs	r1, #152
    lsl	r1, r1, #2
    sub	r1, r1, r0
    lsl	r1, r1, #16
    movs	r0, #252
    lsl	r0, r0, #1
    orr	r1, r0
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    movs	r0, #132
    lsl	r0, r0, #1
    movs	r1, #136
    bl	F_0808277C
    ldr	r3, [r6, #0]
    lsl	r2, r3, #12
    lsr	r1, r2, #24
    movs	r0, #80
    sub	r0, r0, r1
    cmp	r0, #0
    bge	.L_skip_18
    movs	r0, #0
.L_skip_18:
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    ldr	r1, =REG_WIN0V
    strh	r0, [r1, #0]
    add	r1, #14
    movs	r0, #16
    sub	r0, r0, r5
    lsl	r0, r0, #24
    lsr	r0, r0, #16
    orr	r0, r5
    strh	r0, [r1, #0]
    lsr	r1, r2, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #12
    ldr	r5, =0xFFF00FFF
    add	r0, r5, #0
    and	r0, r3
    orr	r0, r1
    str	r0, [r6, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    cmp	r0, #95
    bls	.L_skip_5
    movs	r0, #7
    neg	r0, r0
    ldrb	r1, [r4, #19]
    and	r0, r1
    strb	r0, [r4, #19]
    bl	ClearScreenFade
    ldr	r0, [r6, #0]
    and	r0, r5
    str	r0, [r6, #0]
    ldrh	r2, [r6, #0]
    lsl	r1, r2, #20
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, =0xFFFFF00F
    and	r0, r2
    orr	r0, r1
    strh	r0, [r6, #0]
    b	.L_skip_5
    .ltorg
.L_case_11:
    .hword 0x4C15
    ldr	r1, =0x002001F8
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    movs	r0, #132
    lsl	r0, r0, #1
    movs	r1, #136
    bl	F_0808277C
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000DFFF
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, =REG_BLDCNT
    ldr	r2, =0x00003FBF
    add	r0, r2, #0
    strh	r0, [r1, #0]
    sub	r4, #28
    ldr	r0, [r4, #0]
    ldr	r1, =0xFFF00FFF
    and	r0, r1
    str	r0, [r4, #0]
.L_skip_10:
    ldrh	r2, [r4, #0]
    lsl	r1, r2, #20
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, =0xFFFFF00F
    and	r0, r2
    orr	r0, r1
    strh	r0, [r4, #0]
.L_skip_5:
    movs	r0, #0
    b	.L_return
    .hword 0x0000
    push	{r2, r3, r5, r6, r7}
    lsl	r2, r0, #8
    .ltorg
.L_case_12:
    .hword 0x6830
    lsr	r0, r0, #12
    lsl	r0, r0, #24
    lsr	r5, r0, #26
    cmp	r5, #31
    ble	.L_skip_19
    movs	r5, #31
.L_skip_19:
    add	r4, r6, #0
    add	r4, #28
    ldr	r1, =0x002001F8
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    movs	r0, #132
    lsl	r0, r0, #1
    ldr	r2, [r6, #0]
    lsr	r2, r2, #12
    lsl	r2, r2, #24
    lsr	r2, r2, #25
    movs	r1, #136
    sub	r1, r1, r2
    bl	F_0808277C
    ldr	r0, =REG_BLDY
    strh	r5, [r0, #0]
    ldr	r3, [r6, #0]
    lsl	r2, r3, #12
    lsr	r1, r2, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #12
    ldr	r4, =0xFFF00FFF
    add	r0, r4, #0
    and	r0, r3
    orr	r0, r1
    str	r0, [r6, #0]
    lsr	r2, r2, #24
    cmp	r2, #63
    bls	.L_skip_5
    movs	r0, #128
    lsl	r0, r0, #19
    movs	r1, #0
    strh	r1, [r0, #0]
    movs	r0, #160
    lsl	r0, r0, #19
    strh	r1, [r0, #0]
    bl	F_080E2584
    ldr	r0, [r6, #0]
    and	r0, r4
    str	r0, [r6, #0]
    ldrh	r2, [r6, #0]
    lsl	r1, r2, #20
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, =0xFFFFF00F
    and	r0, r2
    orr	r0, r1
    strh	r0, [r6, #0]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_13:
    .hword 0x2001
    bl	F_080E271C
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r2, =UnkRam_0202B4D0
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFF00FFF
    and	r0, r1
    str	r0, [r2, #0]
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #20
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, =0xFFFFF00F
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_5
    .ltorg
.L_skip_2:
    .hword 0xF063
    .ifdef REGION_JP
    .hword 0xFE5A, 0x2001
    .else
    .hword 0xFECC, 0x2001   @ cdp2	0, 12, cr2, cr12, cr1, {0}
    .endif
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
