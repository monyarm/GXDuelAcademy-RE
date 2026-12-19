.file "_F_08007A08.S"
.thumb
F_08007A08:
    push	{r4, r5, lr}
    sub	sp, #4
    ldr	r1, =PlayerDuelData
    ldr	r2, =0x00005634
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #9
    lsr	r0, r0, #24
    add	r5, r1, #0
    cmp	r0, #21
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
    .word .L_case_7
    .word .L_case_8
    .word .L_case_9
    .word .L_case_10
    .word .L_case_11
    .word .L_case_12
    .word .L_case_13
    .word .L_case_14
    .word .L_case_15
    .word .L_case_16
    .word .L_case_17
    .word .L_case_18
    .word .L_case_19
    .word .L_case_20
    .word .L_case_21
    .word .L_case_22
.L_case:
    bl	F_08009E7C
    cmp	r0, #0
    bne	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    ldr	r2, =PlayerDuelData
    ldr	r3, =0x00005634
    add	r2, r2, r3
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    bl	F_08009E90
    cmp	r0, #0
    bne	.L_skip_6
    b	.L_skip_4
.L_skip_6:
    ldr	r2, =PlayerDuelData
    ldr	r4, =0x00005634
    add	r2, r2, r4
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    ldr	r0, =0x0000562E
    add	r1, r5, r0
    movs	r0, #2
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    ldr	r0, =0x00008025
    movs	r1, #0
    movs	r2, #5
    bl	DrawDialogueNumber
    movs	r0, #37
    movs	r1, #0
    movs	r2, #5
    bl	DrawDialogueNumber
    movs	r0, #30
    bl	F_080220D4
    ldr	r4, =0x00005634
    add	r3, r5, r4
    b	.L_skip_7
    .ltorg
.L_case_4:
    ldr	r0, =0x00008015
    bl	F_080220D4
    ldr	r0, =demo_cyber_end_lines_0
    bl	AnnounceMove
    movs	r0, #1
    movs	r1, #1
    bl	F_0801B28C
    ldr	r2, =PlayerDuelData
    ldr	r0, =0x00005634
    add	r2, r2, r0
    b	.L_skip_5
    .ltorg
.L_case_5:
    ldr	r0, =0x00008016
    bl	F_080220D4
    ldr	r0, =0x00008017
    bl	F_080220D4
    ldr	r0, =demo_cyber_end_lines_1
    bl	AnnounceMove
    b	.L_skip_8
    .ltorg
.L_case_6:
    ldr	r0, =0x0000801A
    bl	F_080220D4
    ldr	r0, =0x0000800D
    bl	F_080220D4
    ldr	r0, =0x0000800E
    bl	F_080220D4
    ldr	r2, =PlayerDuelData
    ldr	r3, =0x00005634
    add	r2, r2, r3
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_7:
    ldr	r4, =0x0000562E
    add	r1, r5, r4
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r3, =0x0000562C
    add	r1, r5, r3
    ldrh	r0, [r1, #0]
    add	r0, #1
    strh	r0, [r1, #0]
    movs	r0, #12
    bl	F_080220D4
    add	r4, #6
    add	r3, r5, r4
    b	.L_skip_7
    .ltorg
.L_case_8:
    movs	r0, #21
    bl	F_080220D4
    ldr	r0, =demo_cyber_end_lines_2
    bl	AnnounceMove
    movs	r0, #0
    movs	r1, #1
    bl	F_0801B28C
    ldr	r2, =PlayerDuelData
    ldr	r0, =0x00005634
    add	r2, r2, r0
    b	.L_skip_5
    .ltorg
.L_case_9:
    ldr	r0, =0x00008016
    bl	F_080220D4
    ldr	r0, =0x00008017
    bl	F_080220D4
    ldr	r2, =PlayerDuelData
    ldr	r3, =PlayerDuelData_unk_2AA6_0
    add	r1, r2, r3
    movs	r0, #128
    ldrb	r4, [r1, #0]
    orr	r0, r4
    strb	r0, [r1, #0]
    ldr	r0, =0x00005634
    add	r2, r2, r0
    b	.L_skip_5
    .ltorg
.L_case_10:
    ldr	r2, =0x0000562E
    add	r1, r5, r2
    movs	r0, #1
    ldrb	r3, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
    movs	r0, #0
    bl	F_08011120
    movs	r1, #63
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, =0x00001408
    orr	r1, r0
    movs	r0, #4
    bl	F_080188AC
    movs	r0, #1
    movs	r1, #4
    movs	r2, #1
    bl	DrawDialogueNumber
    ldr	r0, =demo_cyber_end_lines_3
    bl	AnnounceMove
    movs	r0, #0
    movs	r1, #4
    bl	F_0801AA84
    ldr	r4, =0x00005634
    add	r3, r5, r4
    b	.L_skip_7
    .ltorg
.L_case_11:
    ldr	r0, =demo_cyber_end_lines_4
    bl	AnnounceMove
    bl	CleanupCardActions
    movs	r0, #5
    movs	r1, #1
    movs	r2, #255
    bl	SendCardToGraveyard
    movs	r0, #7
    movs	r1, #1
    movs	r2, #255
    bl	SendCardToGraveyard
    movs	r0, #9
    movs	r1, #1
    movs	r2, #255
    bl	SendCardToGraveyard
    bl	ProcessCardActions
    ldr	r2, =PlayerDuelData
    ldr	r0, =0x00005634
    add	r2, r2, r0
    b	.L_skip_5
    .ltorg
.L_case_12:
    ldr	r0, =demo_cyber_end_lines_5
    bl	AnnounceMove
    b	.L_skip_8
    .ltorg
.L_case_13:
    movs	r0, #1
    str	r0, [sp, #0]
    movs	r0, #0
    movs	r1, #10
    movs	r2, #0
    movs	r3, #1
    bl	RecordMonsterSummon
    ldr	r2, =PlayerDuelData
    ldr	r3, =0x00005634
    add	r2, r2, r3
    b	.L_skip_5
    .ltorg
.L_case_14:
    movs	r0, #0
    movs	r1, #4
    movs	r2, #10
    movs	r3, #15
    bl	F_0801A5BC
    movs	r0, #0
    movs	r1, #4
    movs	r2, #255
    bl	F_08018518
    movs	r0, #32
    bl	F_080220D4
    movs	r0, #1
    movs	r1, #10
    movs	r2, #1
    bl	DrawDialogueNumber
    ldr	r2, =PlayerDuelData
    ldr	r4, =0x00005636
    add	r3, r2, r4
    ldr	r0, =0xFFFF807F
    ldrh	r1, [r3, #0]
    and	r0, r1
    movs	r4, #192
    lsl	r4, r4, #2
    add	r1, r4, #0
    orr	r0, r1
    strh	r0, [r3, #0]
    ldr	r0, =0x00005634
    add	r2, r2, r0
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_15:
    ldr	r1, =0x00005636
    add	r4, r5, r1
    ldrh	r2, [r4, #0]
    lsl	r1, r2, #17
    lsr	r1, r1, #24
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #2
    ldr	r1, =demo_cyber_end_lines
    add	r0, r0, r1
    bl	AnnounceMove
    ldrh	r2, [r4, #0]
    lsl	r1, r2, #17
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #7
    ldr	r3, =0xFFFF807F
    add	r0, r3, #0
    and	r0, r2
    orr	r0, r1
    strh	r0, [r4, #0]
    lsl	r0, r0, #17
    lsr	r0, r0, #24
    cmp	r0, #9
    bhi	.L_skip_9
.L_skip_4:
    movs	r0, #0
    b	.L_skip_10
    .ltorg
.L_skip_9:
    ldr	r4, [pc, #48]
    add	r1, r5, r4
    ldr	r0, [r1, #0]
    ldr	r2, =0xFF807FFF
    and	r0, r2
    str	r0, [r1, #0]
    ldr	r0, =0x00005632
    add	r1, r5, r0
    add	r0, r3, #0
    ldrh	r3, [r1, #0]
    and	r0, r3
    strh	r0, [r1, #0]
    ldr	r0, =0x00005634
    add	r4, r5, r0
    ldr	r3, [r4, #0]
    lsl	r0, r3, #9
    lsr	r0, r0, #24
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #15
    and	r2, r3
    orr	r2, r0
    str	r2, [r4, #0]
    b	.L_skip_4
    .hword 0x0000
    ldrsb	r0, [r6, r0]
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_16:
    movs	r0, #0
    bl	F_08061F14
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r3, =PlayerDuelData
    ldr	r1, =0x00005632
    add	r2, r3, r1
    ldr	r1, =0xFFFF807F
    add	r0, r1, #0
    ldrh	r4, [r2, #0]
    and	r0, r4
    strh	r0, [r2, #0]
    ldr	r2, =0x00005636
    add	r0, r3, r2
    ldrh	r4, [r0, #0]
    and	r1, r4
    strh	r1, [r0, #0]
    ldr	r0, =0x00005634
    add	r3, r3, r0
    ldr	r2, [r3, #0]
    lsl	r1, r2, #9
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #15
    ldr	r0, =0xFF807FFF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_17:
    .hword 0x480E
    bl	AnnounceMove
    ldr	r2, =UnkRam_02020C20
    movs	r0, #1
    ldrb	r1, [r2, #0]
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFE01FFF
    and	r0, r1
    movs	r1, #160
    lsl	r1, r1, #9
    orr	r0, r1
    str	r0, [r2, #0]
    movs	r0, #1
    movs	r1, #10
    movs	r2, #1
    bl	DrawDialogueNumber
    movs	r0, #97
    movs	r1, #10
    movs	r2, #1
    bl	DrawDialogueNumber
    ldr	r2, =PlayerDuelData
    ldr	r3, =0x00005634
    add	r2, r2, r3
    b	.L_skip_5
    .hword 0x0000
    strh	r0, [r0, #26]
    lsr	r5, r7, #5
    .ltorg
.L_case_18:
    ldr	r0, =demo_cyber_end_lines   @ + 136: line 11 text
    add	r0, #136
    ldr	r0, [r0, #0]
    movs	r1, #0
    movs	r2, #0
    bl	ReplaceMonsterOrSpellInTemplate
    movs	r0, #128
    lsl	r0, r0, #1
    ldr	r3, =DuelState + 0x43B
    lsl	r2, r3, #16
    lsr	r2, r2, #16
    lsr	r3, r3, #16
    movs	r1, #7
    bl	DrawDialogueText
    movs	r0, #0
    movs	r1, #0
    bl	F_08021A78
    ldr	r2, =PlayerDuelData
    ldr	r4, =0x00005634
    add	r2, r2, r4
    b	.L_skip_5
    .ltorg
.L_case_19:
    ldr	r0, =UnkRam_02020C20
    ldr	r1, [r0, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    ldrh	r0, [r0, #2]
    lsl	r2, r0, #19
    lsr	r2, r2, #24
    movs	r0, #92
    bl	DrawDialogueNumber
    ldr	r2, =PlayerDuelData
    ldr	r0, =0x00005634
    add	r2, r2, r0
    b	.L_skip_5
    .ltorg
.L_case_20:
    movs	r1, #250
    lsl	r1, r1, #5
    ldr	r3, =0x00000801
    movs	r0, #93
    movs	r2, #0
    bl	DrawDialogueText
.L_skip_8:
    ldr	r2, =PlayerDuelData
    ldr	r1, =0x00005634
    add	r2, r2, r1
.L_skip_5:
    ldr	r3, [r2, #0]
    lsl	r1, r3, #9
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #15
    ldr	r0, =0xFF807FFF
    and	r0, r3
    orr	r0, r1
    str	r0, [r2, #0]
    b	.L_skip_4
    .ltorg
.L_case_21:
    .hword 0x4A09
    add	r1, r5, r2
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    ldr	r0, =demo_cyber_end_lines_12
    bl	AnnounceMove
    ldr	r0, =0x0000802A
    movs	r1, #250
    lsl	r1, r1, #5
    movs	r2, #0
    bl	DrawDialogueNumber
    ldr	r4, =0x00005634
    add	r3, r5, r4
    b	.L_skip_7
    .hword 0x0000
    ldrsb	r6, [r5, r0]
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_22:
    ldr	r0, =0x00005634
    add	r3, r5, r0
.L_skip_7:
    ldr	r2, [r3, #0]
    lsl	r1, r2, #9
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #15
    ldr	r0, =0xFF807FFF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
    b	.L_skip_4
    .ltorg
.L_skip_2:
    movs	r0, #1
.L_skip_10:
    add	sp, #4
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
