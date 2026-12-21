.file "eventPickGiftCard.S"
.thumb
@ Event opcode 59: picks a Level 4+ monster card as a gift.
EventPickGiftCard:
    push	{r4, r5, r6, lr}
    sub	sp, #20
    movs	r6, #0
    ldr	r5, =UnkRam_0203B610
    ldr	r2, =RoomState
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r2, r0
    movs	r0, #128
    ldrb	r1, [r1, #0]
    and	r0, r1
    ldr	r4, =UnkRam_03001800
    cmp	r0, #0
    bne	.L_skip
    strh	r6, [r4, #0]
    strh	r6, [r4, #2]
    movs	r3, #0
    movs	r1, #0
    add	r0, r4, #4
.L_loop:
    strh	r1, [r0, #0]
    add	r0, #2
    add	r3, #1
    cmp	r3, #7
    bls	.L_loop
    movs	r3, #170
    lsl	r3, r3, #1
    add	r1, r2, r3
    movs	r0, #128
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip:
    ldrh	r0, [r4, #0]
    cmp	r0, #10
    bls	.L_skip_2
    b	.L_skip_3
.L_skip_2:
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
.L_case_2:
    movs	r0, #4
    str	r0, [sp, #0]
    movs	r0, #0
    movs	r1, #15
    movs	r2, #4
    movs	r3, #5
    bl	F_080ABBF8
    add	r1, sp, #4
    strh	r0, [r1, #0]
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_4
    bl	ClearScreenFade
    b	.L_skip_5
.L_skip_4:
    ldr	r1, =UnkRam_03001800
    movs	r0, #10
    strh	r0, [r1, #0]
    b	.L_skip_6
    .ltorg
.L_case_3:
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E25BC
    cmp	r0, #1
    beq	.L_skip_7
    b	.L_skip_6
.L_skip_7:
    movs	r0, #0
    bl	RoomCleanupForMenu
    b	.L_skip_5
    .ltorg
.L_case_4:
    movs	r0, #4
    str	r0, [sp, #0]
    movs	r0, #1
    movs	r1, #15
    movs	r2, #4
    movs	r3, #5
    bl	F_080B03B8
    cmp	r0, #1
    beq	.L_skip_8
    b	.L_skip_6
.L_skip_8:
    b	.L_skip_5
.L_case_5:
    bl	F_080B07A4
    cmp	r0, #1
    beq	.L_skip_9
    b	.L_skip_6
.L_skip_9:
    bl	F_080ABAB0
    ldr	r1, =UnkRam_03001800
    strh	r0, [r1, #4]
    b	.L_skip_10
    .ltorg
.L_case_6:
    movs	r0, #0
    movs	r1, #0
    bl	RoomMenuTransitionUpdate
    cmp	r0, #1
    bne	.L_skip_6
    bl	FadeScreenToBlack
    b	.L_skip_5
.L_case_7:
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E2634
    cmp	r0, #1
    bne	.L_skip_6
    movs	r6, #0
    b	.L_skip_5
    .ltorg
.L_case_8:
    movs	r3, #4
    ldrsh	r0, [r4, r3]
    movs	r1, #1
    bl	F_080E592C
.L_case:
    ldrh	r0, [r4, #0]
    add	r0, #1
    strh	r0, [r4, #0]
    b	.L_skip_6
.L_case_9:
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_11
    ldr	r1, =SaveData
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_11
    ldr	r1, =text_4522
    ldr	r2, =card_name_offsets_jp
    movs	r3, #4
    ldrsh	r0, [r4, r3]
    lsl	r0, r0, #2
    add	r0, r0, r2
    ldr	r2, [r0, #0]
    ldr	r0, =card_names_jp
    add	r2, r2, r0
    add	r0, r5, #0
    bl	ReplaceStringInTemplate2
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    ldr	r1, =text_4522
    ldr	r2, =card_name_offsets - 0x4
    movs	r3, #4
    ldrsh	r0, [r4, r3]
    lsl	r0, r0, #2
    add	r0, r0, r2
    ldr	r2, [r0, #0]
    ldr	r0, =card_names
    add	r2, r2, r0
    add	r0, r5, #0
    bl	ReplaceStringInTemplate2
.L_skip_12:
    add	r0, r5, #0
    movs	r1, #12
    bl	F_0809DBA0
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_10:
    bl	F_0809DBB4
    cmp	r0, #5
    bne	.L_skip_13
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FDFF
    and	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    movs	r0, #128
    lsl	r0, r0, #19
    ldrh	r1, [r0, #0]
    movs	r3, #128
    lsl	r3, r3, #2
    add	r2, r3, #0
    orr	r1, r2
    strh	r1, [r0, #0]
    b	.L_skip_6
.L_case_11:
    bl	UpdateHeadChecksum
.L_skip_5:
    ldr	r1, =UnkRam_03001800
.L_skip_10:
    ldrh	r0, [r1, #0]
    add	r0, #1
    strh	r0, [r1, #0]
    b	.L_skip_6
    .ltorg
.L_skip_3:
    movs	r6, #1
.L_skip_6:
    add	r0, r6, #0
    add	sp, #20
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
