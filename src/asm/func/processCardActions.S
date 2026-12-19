.file "processCardActions.S"
.thumb
ProcessCardActions:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #160
    movs	r0, #255
    str	r0, [sp, #52]
    movs	r1, #0
    str	r1, [sp, #56]
    movs	r2, #0
    str	r2, [sp, #60]
    movs	r3, #0
    str	r3, [sp, #64]
    movs	r4, #0
    str	r4, [sp, #68]
    movs	r5, #255
    str	r5, [sp, #72]
    movs	r7, #255
    str	r7, [sp, #76]
    mov	sl, r4
    ldr	r0, =PlayerDuelData
    mov	r9, r0
    mov	r1, sp
    add	r1, #12
    str	r1, [sp, #112]
    mov	r2, sp
    add	r2, #16
    str	r2, [sp, #116]
    mov	r3, sp
    add	r3, #24
    str	r3, [sp, #124]
    mov	r4, sp
    add	r4, #28
    str	r4, [sp, #132]
    mov	r5, sp
    add	r5, #32
    str	r5, [sp, #136]
    mov	r7, sp
    add	r7, #36
    str	r7, [sp, #140]
    mov	r0, sp
    add	r0, #40
    str	r0, [sp, #144]
    add	r1, #32
    str	r1, [sp, #148]
    add	r2, #32
    str	r2, [sp, #152]
    sub	r3, #4
    str	r3, [sp, #120]
    movs	r6, #0
    ldr	r4, =TargetSelect - PlayerDuelData
    add	r4, r9
    mov	ip, r4
    movs	r5, #1
    mov	r8, r5
.L_loop_2:
    mov	r7, sl
    lsl	r4, r7, #1
    mov	r1, sp
    add	r1, r1, r4
    add	r1, #8
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mov	r2, sl
    mul	r2, r0
    add	r2, r9
    ldr	r0, [r2, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    strh	r0, [r1, #0]
    ldr	r0, [sp, #112]
    add	r5, r0, r4
    ldrb	r1, [r2, #31]
    lsr	r3, r1, #3
    add	r1, r2, #0
    add	r1, #32
    movs	r0, #3
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #5
    orr	r0, r3
    strh	r0, [r5, #0]
    ldr	r5, [sp, #116]
    add	r3, r5, r4
    ldrb	r7, [r2, #27]
    lsr	r1, r7, #7
    movs	r0, #63
    ldrb	r2, [r2, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    strh	r0, [r3, #0]
    ldr	r0, [sp, #124]
    add	r0, sl
    strb	r6, [r0, #0]
    ldr	r0, [sp, #132]
    add	r0, sl
    strb	r6, [r0, #0]
    ldr	r0, [sp, #136]
    add	r0, sl
    strb	r6, [r0, #0]
    ldr	r0, [sp, #140]
    add	r0, sl
    strb	r6, [r0, #0]
    ldr	r0, [sp, #144]
    add	r0, sl
    strb	r6, [r0, #0]
    ldr	r0, [sp, #148]
    add	r0, sl
    strb	r6, [r0, #0]
    ldr	r0, [sp, #152]
    add	r0, sl
    strb	r6, [r0, #0]
    add	r4, sp
    add	r4, #20
    movs	r0, #0
    strh	r0, [r4, #0]
    movs	r7, #0
    mov	r1, sl
    add	r1, #1
    str	r1, [sp, #128]
    movs	r0, #11
    mov	r2, sl
    mul	r2, r0
    add	r0, r2, #0
    mov	r3, ip
    add	r2, r0, r3
.L_loop:
    ldrb	r0, [r2, #0]
    cmp	r0, #255
    beq	.L_skip
    mov	r0, r8
    lsl	r0, r7
    ldrh	r5, [r4, #0]
    orr	r0, r5
    strh	r0, [r4, #0]
.L_skip:
    add	r2, #1
    add	r7, #1
    cmp	r7, #4
    ble	.L_loop
    ldr	r7, [sp, #128]
    mov	sl, r7
    mov	r0, sl
    cmp	r0, #1
    ble	.L_loop_2
    ldr	r5, =UnkRam_02022244
.L_loop_3:
    ldrb	r4, [r5, #0]
    bl	F_08015E78
    ldrb	r1, [r5, #0]
    cmp	r1, r4
    bne	.L_loop_3
    ldr	r2, =UnkRam_020214E0
    ldr	r3, =UnkRam_02022244 - UnkRam_020214E0
    add	r1, r2, r3
    ldrb	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_skip_2
    bl	.L_F_0801846E
.L_skip_2:
    movs	r4, #0
    mov	sl, r4
    ldrb	r1, [r1, #0]
    cmp	sl, r1
    blt	.L_F_08016C36
    bl	.L_F_08017ED2
.L_F_08016C36:
    ldr	r5, =0x00000964
    add	r0, r2, r5
    add	r0, sl
    ldrb	r6, [r0, #0]
    mov	r7, sl
    lsl	r0, r7, #1
    ldr	r3, =0x00000B64
    add	r1, r2, r3
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    str	r0, [sp, #80]
    ldr	r4, =0x00000A64
    add	r0, r2, r4
    add	r0, sl
    ldrb	r0, [r0, #0]
    str	r0, [sp, #84]
    add	r0, r6, #0
    movs	r5, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r6, #0
    movs	r7, #128
    and	r0, r7
    asr	r4, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    add	r0, r4, #0
    mul	r0, r2
    add	r1, r1, r0
    ldr	r3, =PlayerDuelData
    add	r2, r1, r3
    ldr	r0, [r2, #48]
    lsl	r3, r0, #12
    lsr	r1, r3, #24
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    str	r0, [sp, #88]
    add	r0, r1, #0
    and	r5, r0
    str	r5, [sp, #92]
    ldr	r7, [sp, #88]
    str	r7, [sp, #96]
    str	r5, [sp, #100]
    ldrh	r1, [r2, #50]
    lsl	r0, r1, #20
    lsr	r0, r0, #24
    movs	r7, #127
    and	r7, r0
    add	r0, r2, #0
    add	r0, #51
    ldrb	r1, [r0, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #31
    mov	r9, r0
    lsl	r1, r1, #26
    lsr	r1, r1, #31
    mov	r8, r1
    movs	r5, #0
    str	r5, [sp, #104]
    movs	r0, #4
    ldr	r1, [sp, #80]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    str	r4, [sp, #96]
    movs	r4, #15
    str	r4, [sp, #100]
.L_skip_3:
    movs	r0, #64
    ldr	r5, [sp, #80]
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_4
    movs	r0, #0
    str	r0, [sp, #64]
    movs	r1, #1
    str	r1, [sp, #60]
    movs	r4, #0
    str	r4, [sp, #68]
    str	r6, [sp, #72]
    ldr	r5, [sp, #84]
    str	r5, [sp, #76]
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldr	r1, =CARD_EXODIA_NECROSS
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_4
    lsr	r1, r3, #24
    movs	r0, #127
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_4
    movs	r2, #192
    lsl	r2, r2, #6
    add	r1, r2, #0
    ldr	r0, [sp, #80]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    movs	r3, #1
    str	r3, [sp, #104]
.L_skip_4:
    ldr	r0, [sp, #80]
    movs	r4, #1
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_5
    add	r0, r6, #0
    movs	r5, #128
    and	r0, r5
    asr	r0, r0, #7
    str	r0, [sp, #96]
    movs	r0, #13
    str	r0, [sp, #100]
    movs	r2, #128
    lsl	r2, r2, #2
    add	r1, r2, #0
    ldr	r0, [sp, #80]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_5
    movs	r3, #0
    str	r3, [sp, #64]
    movs	r4, #0
    str	r4, [sp, #60]
    movs	r5, #1
    str	r5, [sp, #68]
    str	r6, [sp, #72]
    ldr	r0, [sp, #84]
    str	r0, [sp, #76]
.L_skip_5:
    movs	r0, #2
    ldr	r1, [sp, #80]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_6
    add	r0, r6, #0
    movs	r2, #128
    and	r0, r2
    asr	r0, r0, #7
    str	r0, [sp, #96]
    movs	r3, #14
    str	r3, [sp, #100]
.L_skip_6:
    movs	r4, #128
    lsl	r4, r4, #4
    add	r1, r4, #0
    ldr	r0, [sp, #80]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    movs	r5, #17
    str	r5, [sp, #100]
    add	r0, r6, #0
    movs	r1, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r6, #0
    movs	r2, #128
    and	r0, r2
    asr	r0, r0, #7
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r3
    add	r1, r1, r0
    ldr	r4, =PlayerDuelData
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r5, =card_number_to_id
    add	r0, r0, r5
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_GIANT_ORC
    cmp	r1, r0
    bne	.L_skip_9
    b	.L_skip_10
.L_skip_9:
    cmp	r1, r0
    bgt	.L_skip_11
    sub	r0, #82
    cmp	r1, r0
    bne	.L_skip_12
    b	.L_skip_10
.L_skip_12:
    cmp	r1, r0
    bgt	.L_skip_13
    ldr	r0, =CARD_RELINQUISHED
    cmp	r1, r0
    beq	.L_skip_14
    add	r0, #3
    cmp	r1, r0
    beq	.L_skip_14
    b	.L_skip_8
    .ltorg
.L_skip_13:
    ldr	r0, =CARD_DARK_BLADE
    cmp	r1, r0
    bne	.L_skip_15
    b	.L_skip_10
.L_skip_15:
    cmp	r1, r0
    bgt	.L_skip_16
    sub	r0, #29
    b	.L_skip_17
    .ltorg
.L_skip_16:
    ldr	r0, =0x000015D0
    b	.L_skip_17
    .ltorg
.L_skip_11:
    ldr	r0, =CARD_AITSU
    cmp	r1, r0
    beq	.L_skip_10
    cmp	r1, r0
    bgt	.L_skip_18
    sub	r0, #54
    cmp	r1, r0
    beq	.L_skip_10
    cmp	r1, r0
    blt	.L_skip_8
    add	r0, #3
    cmp	r1, r0
    bgt	.L_skip_8
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_8
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_18:
    ldr	r0, =CARD_SOITSU
    cmp	r1, r0
    beq	.L_skip_10
    cmp	r1, r0
    bgt	.L_skip_19
    ldr	r0, =CARD_EXODIA_NECROSS
    cmp	r1, r0
    beq	.L_skip_20
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_19:
    ldr	r0, =0x00001915
.L_skip_17:
    cmp	r1, r0
    beq	.L_skip_10
    b	.L_skip_8
    .ltorg
.L_skip_14:
    add	r0, r6, #0
    bl	F_08015B80
    add	r5, r0, #0
    cmp	r5, #255
    beq	.L_skip_8
    movs	r0, #1
    str	r0, [sp, #104]
    add	r4, r6, #0
    movs	r0, #98
    add	r1, r4, #0
    bl	F_08022084
    movs	r0, #59
    add	r1, r4, #0
    movs	r2, #8
    bl	DrawDialogueNumber
    add	r0, r6, #0
    movs	r1, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r2, #128
    lsr	r0, r6, #7
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r3
    add	r1, r1, r0
    ldr	r4, =PlayerDuelData
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldr	r3, =0x12810000
    lsr	r1, r3, #16
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_8
    ldr	r1, =UnkRam_02020C20
    and	r2, r5
    asr	r0, r2, #7
    lsl	r2, r0, #1
    add	r2, r2, r0
    lsl	r2, r2, #3
    add	r1, #32
    add	r2, r2, r1
    ldr	r4, [sp, #96]
    lsl	r0, r4, #1
    add	r0, r0, r4
    lsl	r0, r0, #3
    add	r0, r0, r1
    ldr	r1, [r2, #0]
    ldr	r0, [r0, #0]
    add	r1, r1, r0
    str	r1, [r2, #0]
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    add	r0, r6, #0
    bl	F_0806178C
    add	r5, r0, #0
    cmp	r5, #255
    beq	.L_skip_8
    movs	r5, #1
    str	r5, [sp, #104]
    b	.L_skip_8
.L_skip_20:
    movs	r0, #1
    str	r0, [sp, #104]
.L_skip_8:
    movs	r0, #16
    ldr	r1, [sp, #80]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_21
    add	r0, r6, #0
    movs	r2, #128
    and	r0, r2
    asr	r0, r0, #7
    str	r0, [sp, #96]
    movs	r3, #12
    str	r3, [sp, #100]
    movs	r7, #0
.L_skip_21:
    movs	r0, #32
    ldr	r4, [sp, #80]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_22
    add	r0, r6, #0
    movs	r5, #128
    and	r0, r5
    asr	r0, r0, #7
    str	r0, [sp, #96]
    movs	r7, #12
    str	r7, [sp, #100]
    add	r1, r0, #0
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    add	r0, r1, #0
    mul	r0, r2
    ldr	r3, =PlayerDuelData
    add	r0, r0, r3
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r7, r0, #25
.L_skip_22:
    ldr	r4, [sp, #100]
    cmp	r4, #14
    beq	.L_skip_23
    cmp	r4, #14
    bgt	.L_skip_24
    cmp	r4, #13
    beq	.L_skip_25
    b	.L_skip_26
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_24:
    ldr	r5, [sp, #100]
    cmp	r5, #15
    beq	.L_skip_27
    b	.L_skip_26
.L_skip_25:
    ldr	r7, [sp, #96]
    lsl	r0, r7, #1
    mov	r2, sp
    add	r2, r2, r0
    add	r2, #8
    ldrh	r1, [r2, #0]
    add	r0, r1, #1
    strh	r0, [r2, #0]
    lsl	r1, r1, #16
    lsr	r7, r1, #16
    b	.L_skip_26
.L_skip_23:
    ldr	r1, [sp, #96]
    lsl	r0, r1, #1
    ldr	r2, [sp, #112]
    add	r0, r2, r0
    b	.L_skip_28
.L_skip_27:
    ldr	r3, [sp, #96]
    lsl	r0, r3, #1
    ldr	r4, [sp, #116]
    add	r0, r4, r0
.L_skip_28:
    ldrh	r2, [r0, #0]
    add	r1, r2, #1
    strh	r1, [r0, #0]
    lsl	r2, r2, #16
    lsr	r7, r2, #16
.L_skip_26:
    movs	r4, #0
    ldr	r5, [sp, #92]
    cmp	r5, #5
    beq	.L_skip_29
    cmp	r5, #5
    bgt	.L_skip_30
    cmp	r5, #0
    beq	.L_skip_31
    b	.L_skip_32
.L_skip_30:
    ldr	r0, [sp, #92]
    cmp	r0, #10
    beq	.L_skip_29
    b	.L_skip_32
.L_skip_31:
    ldr	r1, [sp, #88]
    lsl	r2, r1, #1
    ldr	r3, [sp, #120]
    add	r2, r3, r2
    add	r0, r6, #0
    movs	r5, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r6, #0
    movs	r3, #128
    and	r0, r3
    asr	r0, r0, #7
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r5
    add	r1, r1, r0
    ldr	r0, =PlayerDuelData
    add	r1, r1, r0
    ldrh	r1, [r1, #50]
    lsl	r0, r1, #20
    lsr	r0, r0, #24
    movs	r1, #127
    and	r1, r0
    movs	r0, #1
    lsl	r0, r1
    ldrh	r1, [r2, #0]
    bic	r1, r0
    add	r0, r1, #0
    strh	r0, [r2, #0]
.L_skip_29:
    movs	r0, #64
    ldr	r2, [sp, #80]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_33
    movs	r4, #1
.L_skip_33:
    movs	r3, #128
    lsl	r3, r3, #7
    add	r1, r3, #0
    ldr	r0, [sp, #80]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_34
    movs	r4, #1
.L_skip_34:
    ldr	r0, [sp, #80]
    movs	r5, #128
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_32
    movs	r4, #2
.L_skip_32:
    movs	r0, #128
    lsl	r0, r0, #1
    add	r1, r0, #0
    ldr	r0, [sp, #80]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_35
    add	r1, r6, #0
    movs	r0, #59
    movs	r2, #4
    bl	DrawDialogueNumber
.L_skip_35:
    ldr	r1, [sp, #104]
    cmp	r1, #0
    beq	.L_skip_36
    b	.L_skip_37
.L_skip_36:
    ldr	r2, [sp, #80]
    cmp	r2, #0
    bne	.L_skip_38
    b	.L_skip_37
.L_skip_38:
    ldr	r1, [sp, #96]
    movs	r3, #1
    and	r1, r3
    lsl	r1, r1, #15
    movs	r0, #31
    ldr	r5, [sp, #100]
    and	r0, r5
    lsl	r0, r0, #10
    orr	r1, r0
    movs	r0, #63
    and	r7, r0
    lsl	r0, r7, #4
    orr	r1, r0
    mov	r7, r9
    and	r7, r3
    lsl	r0, r7, #3
    orr	r1, r0
    mov	r0, r8
    and	r0, r3
    lsl	r0, r0, #2
    orr	r1, r0
    orr	r1, r4
    add	r0, r6, #0
    bl	F_080188AC
    cmp	r5, #13
    beq	.L_skip_39
    cmp	r5, #14
    beq	.L_skip_40
    b	.L_skip_37
    .ltorg
.L_skip_39:
    movs	r5, #127
    add	r2, r6, #0
    and	r2, r5
    add	r0, r2, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_37
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #4
    add	r0, r6, #0
    movs	r2, #128
    and	r0, r2
    asr	r4, r0, #7
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    add	r0, r4, #0
    mul	r0, r3
    add	r1, r1, r0
    ldr	r7, =PlayerDuelData
    add	r3, r1, r7
    ldr	r1, [r3, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r5, #0
    and	r0, r1
    cmp	r0, #15
    bne	.L_skip_41
    ldr	r0, [sp, #132]
    add	r1, r0, r4
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
.L_skip_41:
    ldr	r1, [r3, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r5, #0
    and	r0, r1
    cmp	r0, #14
    beq	.L_skip_42
    ldr	r2, [sp, #136]
    add	r1, r2, r4
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
.L_skip_42:
    ldr	r0, [r3, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r1, r5, #0
    and	r1, r0
    cmp	r1, #0
    beq	.L_skip_43
    ldr	r2, =card_stats
    cmp	r1, #17
    bne	.L_skip_44
.L_skip_43:
    ldr	r2, =card_stats
    ldrh	r3, [r3, #36]
    lsl	r0, r3, #17
    lsr	r0, r0, #15
    add	r0, r0, r2
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r1, r0
    lsr	r1, r1, #20
    cmp	r1, #20
    bhi	.L_skip_44
    ldr	r3, [sp, #140]
    add	r1, r3, r4
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
.L_skip_44:
    movs	r5, #127
    add	r0, r6, #0
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r6, #0
    movs	r4, #128
    and	r0, r4
    asr	r4, r0, #7
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    add	r0, r4, #0
    mul	r0, r7
    add	r1, r1, r0
    ldr	r0, =PlayerDuelData
    add	r3, r1, r0
    ldrh	r1, [r3, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_skip_37
    ldr	r1, [r3, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r5, #0
    and	r0, r1
    cmp	r0, #14
    beq	.L_skip_37
    ldr	r2, [sp, #144]
    add	r1, r2, r4
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    b	.L_skip_37
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_40:
    add	r0, r6, #0
    movs	r3, #127
    and	r0, r3
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_37
    add	r0, r6, #0
    movs	r4, #128
    and	r0, r4
    asr	r0, r0, #7
    ldr	r5, [sp, #148]
    add	r0, r5, r0
    ldrb	r1, [r0, #0]
    add	r1, #1
    strb	r1, [r0, #0]
.L_skip_37:
    ldr	r2, =PlayerDuelData
    movs	r7, #127
    add	r0, r6, #0
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r4, #128
    lsr	r0, r6, #7
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r3
    add	r1, r1, r0
    add	r1, r1, r2
    mov	r8, r1
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r5, =card_number_to_id
    add	r0, r0, r5
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_GROUND_COLLAPSE
    mov	r9, r2
    cmp	r1, r0
    bne	.L_skip_45
    b	.L_skip_46
.L_skip_45:
    cmp	r1, r0
    bgt	.L_skip_47
    ldr	r0, =CARD_SNATCH_STEAL
    cmp	r1, r0
    beq	.L_skip_48
    b	.L_skip_49
    .ltorg
.L_skip_47:
    ldr	r0, =CARD_OJAMA_KING
    cmp	r1, r0
    beq	.L_skip_46
    b	.L_skip_49
    .ltorg
.L_skip_48:
    mov	r0, r8
    ldr	r1, [r0, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r7, #0
    and	r0, r1
    cmp	r0, #5
    bne	.L_skip_49
    mov	r1, r8
    add	r1, #60
    ldrb	r0, [r1, #0]
    cmp	r0, #255
    beq	.L_skip_49
    add	r5, r0, #0
    str	r3, [sp, #156]
    bl	F_08015D88
    lsl	r0, r0, #16
    ldr	r3, [sp, #156]
    cmp	r0, #0
    bne	.L_skip_49
    add	r0, r5, #0
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r5, #0
    and	r0, r4
    asr	r0, r0, #7
    mul	r0, r3
    add	r1, r1, r0
    add	r9, r1
    mov	r1, r9
    ldr	r0, [r1, #48]
    lsl	r3, r0, #12
    lsr	r1, r3, #24
    add	r0, r7, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_49
    add	r0, r1, #0
    add	r2, r4, #0
    and	r2, r0
    mov	r7, r8
    ldr	r1, [r7, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    lsr	r2, r2, #7
    add	r0, r4, #0
    and	r0, r1
    lsr	r0, r0, #7
    cmp	r2, r0
    bne	.L_skip_49
    lsr	r0, r3, #24
    add	r1, r4, #0
    and	r1, r0
    lsr	r1, r1, #7
    movs	r7, #1
    sub	r1, r7, r1
    lsl	r1, r1, #1
    ldr	r0, [sp, #120]
    add	r1, r0, r1
    ldrh	r1, [r1, #0]
    add	r0, r5, #0
    bl	F_0801A8A4
    add	r3, r0, #0
    cmp	r3, #0
    bne	.L_skip_50
    mov	r1, r8
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r4, r0
    lsr	r1, r4, #7
    movs	r2, #1
    and	r1, r2
    lsl	r1, r1, #15
    movs	r0, #65
    orr	r1, r0
    add	r2, r6, #0
    add	r0, r5, #0
    bl	SendCardToGraveyard
    ldr	r5, =UnkRam_02022244
.L_loop_4:
    ldrb	r4, [r5, #0]
    bl	F_08015E78
    ldrb	r3, [r5, #0]
    cmp	r3, r4
    bne	.L_loop_4
    b	.L_skip_49
    .ltorg
.L_skip_50:
    mov	r5, r9
    ldr	r0, [r5, #48]
    lsl	r0, r0, #12
    lsr	r2, r0, #24
    add	r1, r4, #0
    and	r1, r2
    lsr	r1, r1, #7
    sub	r1, r7, r1
    lsl	r1, r1, #1
    ldr	r2, [sp, #120]
    add	r1, r2, r1
    lsr	r0, r0, #24
    and	r4, r0
    lsr	r0, r4, #7
    sub	r0, r7, r0
    lsl	r0, r0, #1
    add	r0, r2, r0
    ldrh	r0, [r0, #0]
    orr	r3, r0
    strh	r3, [r1, #0]
    b	.L_skip_49
.L_skip_46:
    add	r0, r6, #0
    bl	F_080197A8
.L_skip_49:
    movs	r3, #128
    lsl	r3, r3, #4
    add	r1, r3, #0
    ldr	r0, [sp, #80]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_51
    b	.L_skip_52
.L_skip_51:
    movs	r4, #1
    str	r4, [sp, #64]
    movs	r5, #0
    str	r5, [sp, #60]
    movs	r7, #0
    str	r7, [sp, #68]
    str	r6, [sp, #72]
    movs	r3, #127
    add	r4, r6, #0
    and	r4, r3
    lsl	r0, r4, #2
    add	r0, r0, r4
    lsl	r0, r0, #4
    movs	r1, #128
    mov	r8, r1
    add	r2, r6, #0
    lsr	r1, r2, #7
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mov	r9, r5
    mov	r7, r9
    mul	r7, r1
    add	r1, r7, #0
    add	r0, r0, r1
    ldr	r1, =PlayerDuelData
    add	r5, r0, r1
    ldr	r0, [r5, #52]
    lsl	r0, r0, #15
    lsr	r0, r0, #20
    str	r0, [sp, #76]
    add	r1, r2, #0
    movs	r0, #59
    movs	r2, #5
    str	r3, [sp, #156]
    bl	DrawDialogueNumber
    sub	r4, #100
    ldr	r3, [sp, #156]
    cmp	r4, #26
    bhi	.L_skip_53
    ldrh	r5, [r5, #36]
    lsl	r0, r5, #17
    lsr	r0, r0, #17
    cmp	r0, #7
    beq	.L_skip_54
    b	.L_skip_55
.L_skip_54:
    ldr	r2, [sp, #64]
    ldr	r3, [sp, #88]
    sub	r0, r2, r3
    movs	r1, #250
    lsl	r1, r1, #1
    bl	F_0801ABF0
    b	.L_skip_55
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_53:
    ldr	r0, [r5, #52]
    lsl	r0, r0, #15
    lsr	r7, r0, #20
    ldrh	r4, [r5, #36]
    lsl	r0, r4, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_APPRENTICE_MAGICIAN
    cmp	r1, r0
    beq	.L_skip_56
    ldr	r0, =CARD_D_D_ASSAILANT
    cmp	r1, r0
    bne	.L_skip_57
.L_skip_56:
    ldr	r4, [r5, #48]
    lsl	r4, r4, #12
    lsr	r1, r4, #24
    mov	r0, r8
    and	r0, r1
    lsr	r0, r0, #7
    movs	r2, #1
    and	r0, r2
    lsl	r0, r0, #31
    movs	r1, #211
    lsl	r1, r1, #21
    ldr	r5, [sp, #72]
    orr	r1, r5
    orr	r0, r1
    lsl	r1, r7, #24
    add	r2, r7, #0
    and	r2, r3
    lsl	r3, r2, #2
    add	r3, r3, r2
    lsl	r3, r3, #4
    mov	r2, r8
    and	r2, r7
    asr	r2, r2, #7
    mov	r5, r9
    mul	r5, r2
    add	r2, r5, #0
    add	r3, r3, r2
    ldr	r2, =PlayerDuelData
    add	r3, r3, r2
    ldr	r2, [r3, #48]
    lsr	r2, r2, #12
    lsl	r2, r2, #24
    lsr	r1, r1, #8
    orr	r1, r2
    lsr	r1, r1, #16
    lsr	r4, r4, #24
    lsl	r4, r4, #8
    ldr	r3, [sp, #72]
    orr	r4, r3
    lsl	r4, r4, #16
    orr	r1, r4
    bl	F_080314B4
.L_skip_57:
    ldr	r4, =PlayerDuelData
    mov	r9, r4
    movs	r4, #127
    add	r0, r7, #0
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r5, #128
    add	r0, r7, #0
    and	r0, r5
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	r8, r2
    mov	r3, r8
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r9
    ldrh	r2, [r1, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    ldr	r3, =card_number_to_id
    add	r0, r0, r3
    ldrh	r2, [r0, #0]
    ldr	r0, =CARD_SPHINX_TELEIA
    cmp	r2, r0
    bgt	.L_skip_55
    sub	r0, #1
    cmp	r2, r0
    blt	.L_skip_55
    ldr	r0, [r1, #48]
    lsl	r3, r0, #12
    lsr	r1, r3, #24
    add	r0, r4, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_55
    add	r0, r6, #0
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r6, #0
    and	r0, r5
    asr	r0, r0, #7
    mov	r4, r8
    mul	r4, r0
    add	r0, r4, #0
    add	r1, r1, r0
    mov	r0, r9
    add	r4, r1, r0
    add	r0, r4, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    cmp	r0, #0
    bge	.L_skip_55
    lsr	r1, r3, #24
    add	r0, r5, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    movs	r1, #1
    and	r0, r1
    lsl	r0, r0, #31
    movs	r1, #255
    and	r1, r7
    movs	r2, #211
    lsl	r2, r2, #21
    orr	r1, r2
    orr	r0, r1
    lsl	r1, r7, #24
    lsr	r1, r1, #24
    lsr	r2, r3, #24
    lsl	r2, r2, #8
    orr	r1, r2
    ldr	r3, [r4, #48]
    lsr	r3, r3, #12
    lsl	r3, r3, #24
    lsl	r2, r6, #16
    orr	r2, r3
    orr	r1, r2
    bl	F_080314B4
.L_skip_55:
    add	r0, r6, #0
    movs	r2, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r6, #0
    movs	r3, #128
    and	r0, r3
    asr	r0, r0, #7
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r4
    add	r1, r1, r0
    ldr	r5, =PlayerDuelData
    add	r1, r1, r5
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    movs	r0, #128
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_52
    ldr	r1, =DuelState
    ldr	r7, =0x00000E3E
    add	r0, r1, r7
    ldrb	r0, [r0, #0]
    cmp	r0, r6
    bne	.L_skip_52
    movs	r0, #192
    ldr	r2, =DuelState_unk_63C_0
    add	r1, r1, r2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_52
    ldr	r0, =SysState
    movs	r3, #130
    lsl	r3, r3, #2
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsl	r4, r0, #22
    lsr	r4, r4, #26
    add	r0, r6, #0
    bl	GetCardName
    add	r2, r0, #0
    add	r0, r4, #0
    movs	r1, #11
    movs	r3, #0
    bl	ShowEffectActivationDialogue
.L_skip_52:
    movs	r4, #1
    mov	r9, r4
    ldr	r0, [sp, #80]
    movs	r5, #1
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_58
    b	.L_skip_59
.L_skip_58:
    add	r0, r6, #0
    movs	r1, #5
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_60
    b	.L_skip_59
.L_skip_60:
    movs	r5, #127
    add	r1, r6, #0
    and	r1, r5
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bhi	.L_skip_61
    b	.L_skip_59
.L_skip_61:
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    movs	r4, #128
    lsr	r1, r6, #7
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r7
    add	r0, r0, r1
    ldr	r1, =PlayerDuelData
    add	r7, r0, r1
    ldr	r0, [r7, #52]
    lsl	r0, r0, #15
    lsr	r0, r0, #20
    mov	r8, r0
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    mov	r0, r8
    and	r0, r4
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    ldr	r3, =PlayerDuelData
    add	r1, r1, r3
    ldrh	r2, [r1, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    ldr	r3, =card_number_to_id
    add	r0, r0, r3
    ldrh	r2, [r0, #0]
    ldr	r0, =CARD_SHINATO_KING_OF_A_HIGHER_PLANE
    cmp	r2, r0
    beq	.L_skip_62
    ldr	r0, =CARD_MILLENNIUM_SCORPION
    cmp	r2, r0
    beq	.L_skip_63
    b	.L_skip_64
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_62:
    ldr	r0, [r1, #48]
    lsl	r3, r0, #12
    lsr	r1, r3, #24
    add	r0, r5, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_64
    add	r0, r7, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    cmp	r0, #0
    bge	.L_skip_64
    add	r0, r1, #0
    and	r4, r0
    lsr	r0, r4, #7
    mov	r4, r9
    and	r0, r4
    lsl	r0, r0, #31
    movs	r1, #255
    mov	r5, r8
    and	r1, r5
    movs	r2, #227
    lsl	r2, r2, #21
    orr	r1, r2
    orr	r0, r1
    lsl	r1, r5, #24
    lsr	r1, r1, #24
    lsr	r2, r3, #24
    lsl	r2, r2, #8
    orr	r1, r2
    ldr	r3, [r7, #48]
    lsr	r3, r3, #12
    lsl	r3, r3, #24
    lsl	r2, r6, #16
    orr	r2, r3
    orr	r1, r2
    bl	F_080314B4
    b	.L_skip_64
.L_skip_63:
    ldr	r0, [r1, #48]
    lsl	r3, r0, #12
    lsr	r1, r3, #24
    add	r0, r5, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_64
    add	r0, r1, #0
    and	r4, r0
    lsr	r0, r4, #7
    mov	r1, r9
    and	r0, r1
    lsl	r0, r0, #31
    movs	r1, #255
    mov	r2, r8
    and	r1, r2
    movs	r2, #227
    lsl	r2, r2, #21
    orr	r1, r2
    orr	r0, r1
    mov	r4, r8
    lsl	r1, r4, #24
    lsr	r1, r1, #24
    lsr	r2, r3, #24
    lsl	r2, r2, #8
    orr	r1, r2
    ldr	r3, [r7, #48]
    lsr	r3, r3, #12
    lsl	r3, r3, #24
    lsl	r2, r6, #16
    orr	r2, r3
    orr	r1, r2
    bl	F_080314B4
.L_skip_64:
    add	r0, r6, #0
    movs	r5, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r6, #0
    movs	r7, #128
    and	r0, r7
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    ldr	r3, =PlayerDuelData
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r4, =card_number_to_id
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =0x0000156D
    add	r5, r4, #0
    mov	r9, r5
    cmp	r1, r0
    bgt	.L_skip_65
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_66
    b	.L_skip_67
.L_skip_66:
    ldr	r0, =CARD_FLYING_KAMAKIRI_1
    cmp	r1, r0
    bgt	.L_skip_68
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_69
    b	.L_skip_67
.L_skip_69:
    sub	r0, #9
    cmp	r1, r0
    bne	.L_skip_70
    b	.L_skip_67
.L_skip_70:
    cmp	r1, r0
    bgt	.L_skip_71
    sub	r0, #42
    cmp	r1, r0
    bne	.L_skip_72
    b	.L_skip_67
.L_skip_72:
    add	r0, #40
    b	.L_skip_73
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_71:
    ldr	r0, =CARD_GIANT_GERM
    cmp	r1, r0
    bge	.L_skip_74
    b	.L_skip_59
.L_skip_74:
    add	r0, #1
    cmp	r1, r0
    bgt	.L_skip_75
    b	.L_skip_67
.L_skip_75:
    add	r0, #2
    b	.L_skip_73
    .ltorg
.L_skip_68:
    ldr	r0, =0x000013C7
    cmp	r1, r0
    beq	.L_skip_67
    cmp	r1, r0
    bgt	.L_skip_76
    sub	r0, #133
    cmp	r1, r0
    beq	.L_skip_67
    cmp	r1, r0
    bge	.L_skip_77
    b	.L_skip_59
.L_skip_77:
    add	r0, #92
    cmp	r1, r0
    ble	.L_skip_78
    b	.L_skip_59
.L_skip_78:
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_79
    b	.L_skip_59
.L_skip_79:
    b	.L_skip_67
    .ltorg
.L_skip_76:
    ldr	r0, =CARD_KELDO
    cmp	r1, r0
    beq	.L_skip_67
    cmp	r1, r0
    bgt	.L_skip_80
    sub	r0, #10
    b	.L_skip_73
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_80:
    ldr	r0, =CARD_AGIDO
    cmp	r1, r0
    beq	.L_skip_67
    add	r0, #57
    b	.L_skip_73
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_65:
    ldr	r0, =CARD_MASKED_DRAGON
    cmp	r1, r0
    bgt	.L_skip_81
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_67
    ldr	r0, =CARD_DARK_FLARE_KNIGHT
    cmp	r1, r0
    beq	.L_skip_67
    cmp	r1, r0
    bgt	.L_skip_82
    sub	r0, #177
    cmp	r1, r0
    beq	.L_skip_67
    cmp	r1, r0
    bgt	.L_skip_83
    sub	r0, #32
    b	.L_skip_73
    .ltorg
.L_skip_83:
    ldr	r0, =0x00001616
    b	.L_skip_73
    .ltorg
.L_skip_82:
    ldr	r0, =CARD_GIGANTES
    cmp	r1, r0
    blt	.L_skip_59
    add	r0, #1
    cmp	r1, r0
    ble	.L_skip_67
    ldr	r0, =0x000017D6
    b	.L_skip_73
    .ltorg
.L_skip_81:
    ldr	r0, =CARD_KING_OF_THE_SKULL_SERVANTS
    cmp	r1, r0
    beq	.L_skip_67
    cmp	r1, r0
    bgt	.L_skip_84
    sub	r0, #92
    cmp	r1, r0
    beq	.L_skip_67
    cmp	r1, r0
    bgt	.L_skip_85
    sub	r0, #2
    b	.L_skip_73
    .ltorg
.L_skip_85:
    ldr	r0, =0x000018B7
    b	.L_skip_73
    .ltorg
.L_skip_84:
    ldr	r0, =CARD_WROUGHTWEILER
    cmp	r1, r0
    beq	.L_skip_67
    cmp	r1, r0
    bgt	.L_skip_86
    sub	r0, #3
.L_skip_73:
    cmp	r1, r0
    beq	.L_skip_67
    b	.L_skip_59
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_86:
    ldr	r0, =CARD_T_A_D_P_O_L_E
    cmp	r1, r0
    beq	.L_skip_67
    add	r0, #32
    cmp	r1, r0
    bne	.L_skip_59
.L_skip_67:
    ldr	r7, =PlayerDuelData
    movs	r2, #127
    mov	r0, r8
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r5, #128
    mov	r0, r8
    and	r0, r5
    asr	r0, r0, #7
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r3
    add	r1, r1, r0
    add	r4, r1, r7
    ldrh	r1, [r4, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldr	r1, =CARD_ANCIENT_GEAR_BEAST
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    beq	.L_skip_59
    ldr	r0, [sp, #96]
    movs	r1, #1
    and	r0, r1
    lsl	r0, r0, #31
    movs	r1, #228
    lsl	r1, r1, #21
    orr	r1, r6
    orr	r0, r1
    add	r1, r6, #0
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    add	r1, r6, #0
    and	r1, r5
    asr	r1, r1, #7
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r7
    ldr	r1, [r2, #48]
    lsr	r1, r1, #12
    lsl	r1, r1, #24
    lsr	r1, r1, #16
    orr	r1, r6
    mov	r2, r8
    lsl	r3, r2, #24
    ldr	r2, [r4, #48]
    lsr	r2, r2, #12
    lsl	r2, r2, #24
    lsr	r3, r3, #8
    orr	r3, r2
    orr	r1, r3
    bl	F_080314B4
.L_skip_59:
    ldr	r3, =0x00004040
    add	r1, r3, #0
    ldr	r0, [sp, #80]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_87
    b	.L_skip_88
.L_skip_87:
    movs	r3, #1
    ldr	r0, [sp, #80]
    and	r0, r3
    ldr	r4, =PlayerDuelData
    mov	r9, r4
    cmp	r0, #0
    bne	.L_skip_89
    b	.L_skip_90
.L_skip_89:
    ldr	r5, [sp, #92]
    cmp	r5, #13
    bne	.L_skip_91
    b	.L_skip_90
.L_skip_91:
    ldr	r7, [sp, #100]
    cmp	r7, #13
    beq	.L_skip_92
    b	.L_skip_90
.L_skip_92:
    movs	r5, #127
    add	r0, r6, #0
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r4, #128
    lsr	r0, r6, #7
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r7
    add	r1, r1, r0
    mov	r0, r9
    add	r2, r1, r0
    ldrh	r1, [r2, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =0x00001544
    cmp	r1, r0
    bgt	.L_skip_93
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_94
    sub	r0, #221
    cmp	r1, r0
    beq	.L_skip_95
    cmp	r1, r0
    bgt	.L_skip_96
    sub	r0, #192
    b	.L_skip_97
    .ltorg
.L_skip_96:
    ldr	r0, =0x000014E9
    b	.L_skip_97
    .ltorg
.L_skip_93:
    ldr	r0, =CARD_THE_THING_IN_THE_CRATER
    cmp	r1, r0
    beq	.L_skip_98
    cmp	r1, r0
    bgt	.L_skip_99
    sub	r0, #183
    cmp	r1, r0
    beq	.L_skip_95
    add	r0, #16
.L_skip_97:
    cmp	r1, r0
    beq	.L_skip_95
    b	.L_skip_100
    .ltorg
.L_skip_99:
    ldr	r0, =CARD_MECHA_DOG_MARRON
    cmp	r1, r0
    bne	.L_skip_101
    b	.L_skip_102
.L_skip_101:
    add	r0, #65
    cmp	r1, r0
    beq	.L_skip_95
    b	.L_skip_100
.L_skip_95:
    ldr	r0, [sp, #96]
    movs	r2, #1
    and	r0, r2
    lsl	r0, r0, #31
    movs	r1, #228
    lsl	r1, r1, #21
    orr	r1, r6
    orr	r0, r1
    add	r1, r6, #0
    movs	r3, #127
    and	r1, r3
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    add	r1, r6, #0
    movs	r4, #128
    and	r1, r4
    asr	r1, r1, #7
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r5
    add	r2, r2, r1
    ldr	r7, =PlayerDuelData
    add	r2, r2, r7
    ldr	r1, [r2, #48]
    lsr	r1, r1, #12
    lsl	r1, r1, #24
    lsr	r1, r1, #16
    orr	r1, r6
    ldr	r2, [sp, #84]
    and	r2, r3
    lsl	r3, r2, #2
    add	r3, r3, r2
    lsl	r3, r3, #4
    ldr	r2, [sp, #84]
    and	r2, r4
    lsl	r2, r2, #16
    lsr	r2, r2, #23
    mul	r2, r5
    add	r3, r3, r2
    b	.L_skip_103
    .ltorg
.L_skip_94:
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_104
    b	.L_skip_100
.L_skip_104:
    ldr	r0, [sp, #92]
    cmp	r0, #5
    beq	.L_skip_105
    b	.L_skip_106
.L_skip_105:
    ldr	r0, [sp, #96]
    and	r0, r3
    lsl	r0, r0, #31
    movs	r1, #228
    lsl	r1, r1, #21
    orr	r1, r6
    orr	r0, r1
    ldr	r1, [r2, #48]
    lsr	r1, r1, #12
    lsl	r1, r1, #24
    lsr	r1, r1, #16
    orr	r1, r6
    ldr	r2, [sp, #84]
    and	r2, r5
    lsl	r3, r2, #2
    add	r3, r3, r2
    lsl	r3, r3, #4
    ldr	r2, [sp, #84]
    and	r4, r2
    lsr	r2, r4, #7
    mul	r2, r7
    add	r3, r3, r2
    add	r3, r9
    b	.L_skip_107
.L_skip_98:
    ldr	r5, [sp, #92]
    cmp	r5, #5
    beq	.L_skip_108
    cmp	r5, #5
    bgt	.L_skip_109
    cmp	r5, #0
    beq	.L_skip_108
    b	.L_skip_100
.L_skip_109:
    ldr	r7, [sp, #92]
    cmp	r7, #10
    beq	.L_skip_108
    cmp	r7, #17
    beq	.L_skip_108
    b	.L_skip_100
.L_skip_108:
    ldr	r0, [sp, #96]
    movs	r1, #1
    and	r0, r1
    lsl	r0, r0, #31
    movs	r1, #228
    lsl	r1, r1, #21
    orr	r1, r6
    orr	r0, r1
    add	r1, r6, #0
    movs	r2, #127
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    add	r1, r6, #0
    movs	r3, #128
    and	r1, r3
    asr	r1, r1, #7
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r4
    add	r2, r2, r1
    ldr	r5, =PlayerDuelData
    add	r2, r2, r5
    ldr	r1, [r2, #48]
    lsr	r1, r1, #12
    lsl	r1, r1, #24
    lsr	r1, r1, #16
    orr	r1, r6
    ldr	r2, [sp, #84]
    movs	r7, #127
    and	r2, r7
    lsl	r3, r2, #2
    add	r3, r3, r2
    lsl	r3, r3, #4
    ldr	r2, [sp, #84]
    movs	r4, #128
    and	r2, r4
    lsl	r2, r2, #16
    lsr	r2, r2, #23
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mul	r2, r5
    add	r3, r3, r2
    ldr	r7, =PlayerDuelData
.L_skip_103:
    add	r3, r3, r7
.L_skip_107:
    ldr	r3, [r3, #48]
    lsr	r3, r3, #12
    lsl	r3, r3, #24
    ldr	r4, [sp, #84]
    lsl	r2, r4, #16
    orr	r2, r3
    orr	r1, r2
    bl	F_080314B4
    b	.L_skip_100
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_102:
    ldr	r5, [sp, #92]
    cmp	r5, #5
    beq	.L_skip_110
    cmp	r5, #5
    bgt	.L_skip_111
    cmp	r5, #0
    beq	.L_skip_110
    b	.L_skip_100
.L_skip_111:
    ldr	r7, [sp, #92]
    cmp	r7, #10
    bne	.L_skip_100
.L_skip_110:
    movs	r0, #128
    lsl	r0, r0, #4
    add	r1, r0, #0
    ldr	r0, [sp, #80]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_100
    add	r0, r6, #0
    movs	r1, #5
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_100
    ldr	r0, [sp, #96]
    movs	r1, #1
    and	r0, r1
    lsl	r0, r0, #31
    movs	r1, #228
    lsl	r1, r1, #21
    orr	r1, r6
    orr	r0, r1
    add	r1, r6, #0
    movs	r2, #127
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    add	r1, r6, #0
    movs	r3, #128
    and	r1, r3
    asr	r1, r1, #7
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r4
    add	r2, r2, r1
    ldr	r5, =PlayerDuelData
    add	r2, r2, r5
    ldr	r1, [r2, #48]
    lsr	r1, r1, #12
    lsl	r1, r1, #24
    lsr	r1, r1, #16
    orr	r1, r6
    ldr	r2, [sp, #84]
    movs	r7, #127
    and	r2, r7
    lsl	r3, r2, #2
    add	r3, r3, r2
    lsl	r3, r3, #4
    ldr	r2, [sp, #84]
    movs	r4, #128
    and	r2, r4
    lsl	r2, r2, #16
    lsr	r2, r2, #23
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mul	r2, r5
    add	r3, r3, r2
    ldr	r7, =PlayerDuelData
    add	r3, r3, r7
    ldr	r3, [r3, #48]
    lsr	r3, r3, #12
    lsl	r3, r3, #24
    ldr	r4, [sp, #84]
    lsl	r2, r4, #16
    orr	r2, r3
    orr	r1, r2
    bl	F_080314B4
.L_skip_100:
    ldr	r5, =PlayerDuelData
    mov	r9, r5
    ldr	r7, [sp, #92]
    cmp	r7, #5
    beq	.L_skip_112
.L_skip_106:
    ldr	r0, [sp, #92]
    cmp	r0, #5
    bgt	.L_skip_113
    cmp	r0, #0
    beq	.L_skip_112
    b	.L_skip_90
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_113:
    ldr	r1, [sp, #92]
    cmp	r1, #10
    beq	.L_skip_112
    cmp	r1, #17
    bne	.L_skip_90
.L_skip_112:
    ldr	r2, =card_stats
    add	r0, r6, #0
    movs	r3, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r6, #0
    movs	r4, #128
    and	r0, r4
    asr	r0, r0, #7
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r1, r1, #17
    lsr	r0, r1, #15
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    lsr	r0, r0, #29
    cmp	r0, #4
    beq	.L_skip_114
    lsr	r0, r1, #16
    ldr	r7, =card_number_to_id
    add	r0, r0, r7
    ldr	r1, =CARD_ELEMENTAL_MISTRESS_DORIADO
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_90
.L_skip_114:
    ldr	r0, [sp, #152]
    ldr	r2, [sp, #88]
    add	r1, r0, r2
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
.L_skip_90:
    ldr	r3, =0x00004040
    add	r1, r3, #0
    ldr	r0, [sp, #80]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_115
    b	.L_skip_88
.L_skip_115:
    movs	r2, #127
    add	r0, r6, #0
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r6, #0
    movs	r4, #128
    and	r0, r4
    asr	r0, r0, #7
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r9
    add	r0, r1, #0
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #11
    bne	.L_skip_116
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r2, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_116
    movs	r7, #1
    str	r7, [sp, #56]
    str	r6, [sp, #52]
.L_skip_116:
    movs	r7, #127
    add	r2, r6, #0
    and	r2, r7
    add	r0, r2, #0
    sub	r0, #100
    cmp	r0, #26
    bhi	.L_skip_117
    ldr	r0, [sp, #92]
    cmp	r0, #0
    beq	.L_skip_118
    b	.L_skip_119
.L_skip_118:
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #4
    add	r0, r6, #0
    movs	r2, #128
    and	r0, r2
    asr	r0, r0, #7
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r3
    add	r1, r1, r0
    ldr	r4, =PlayerDuelData
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    cmp	r0, #11
    beq	.L_skip_120
    b	.L_skip_119
.L_skip_120:
    ldr	r0, [sp, #88]
    movs	r1, #150
    lsl	r1, r1, #1
    bl	F_0801ABF0
    b	.L_skip_119
    .ltorg
.L_skip_117:
    lsl	r0, r2, #2
    add	r0, r0, r2
    lsl	r0, r0, #4
    movs	r4, #128
    lsr	r1, r6, #7
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mov	r8, r5
    mov	r2, r8
    mul	r2, r1
    add	r1, r2, #0
    add	r0, r0, r1
    mov	r3, r9
    add	r2, r0, r3
    ldrh	r5, [r2, #36]
    lsl	r0, r5, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_ANDRO_SPHINX
    cmp	r1, r0
    beq	.L_skip_121
    cmp	r1, r0
    bgt	.L_skip_122
    ldr	r0, =CARD_CHIMERA_THE_FLYING_MYTHICAL_BEAST
    cmp	r1, r0
    beq	.L_skip_123
    ldr	r0, =CARD_BALLOON_LIZARD
    cmp	r1, r0
    beq	.L_skip_124
    b	.L_skip_125
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_122:
    ldr	r0, =CARD_KOZAKY_S_SELF_DESTRUCT_BUTTON
    cmp	r1, r0
    beq	.L_skip_126
    cmp	r1, r0
    bgt	.L_skip_127
    ldr	r0, =CARD_SPHINX_TELEIA
    cmp	r1, r0
    beq	.L_skip_128
    b	.L_skip_125
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_127:
    ldr	r0, =CARD_GIANT_KOZAKY
    cmp	r1, r0
    bne	.L_skip_129
    b	.L_skip_130
.L_skip_129:
    b	.L_skip_125
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_123:
    ldr	r3, [sp, #92]
    cmp	r3, #0
    beq	.L_skip_131
    b	.L_skip_119
.L_skip_131:
    ldr	r5, [sp, #96]
    movs	r0, #1
    and	r5, r0
    lsl	r0, r5, #31
    movs	r1, #228
    lsl	r1, r1, #21
    orr	r1, r6
    orr	r0, r1
    ldr	r1, [r2, #48]
    lsr	r1, r1, #12
    lsl	r1, r1, #24
    lsr	r1, r1, #16
    orr	r1, r6
    ldr	r2, [sp, #84]
    and	r2, r7
    lsl	r3, r2, #2
    add	r3, r3, r2
    lsl	r3, r3, #4
    ldr	r2, [sp, #84]
    and	r4, r2
    lsr	r2, r4, #7
    mov	r4, r8
    mul	r4, r2
    add	r2, r4, #0
    add	r3, r3, r2
    add	r3, r9
    ldr	r3, [r3, #48]
    lsr	r3, r3, #12
    lsl	r3, r3, #24
    ldr	r5, [sp, #84]
    lsl	r2, r5, #16
    orr	r2, r3
    orr	r1, r2
    bl	F_080314B4
    b	.L_skip_125
.L_skip_124:
    ldr	r0, [sp, #84]
    cmp	r0, #255
    bne	.L_skip_132
    b	.L_skip_125
.L_skip_132:
    add	r5, r2, #0
    add	r5, #58
    ldrb	r0, [r5, #0]
    cmp	r0, #0
    bne	.L_skip_133
    b	.L_skip_125
.L_skip_133:
    ldr	r0, [sp, #88]
    add	r1, r6, #0
    bl	F_0801AA84
    ldr	r0, [sp, #84]
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    ldr	r2, [sp, #84]
    and	r2, r4
    lsr	r0, r2, #7
    mov	r3, r8
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r9
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r4, r0
    lsr	r0, r4, #7
    ldrb	r2, [r5, #0]
    lsl	r1, r2, #1
    add	r1, r1, r2
    lsl	r1, r1, #3
    add	r1, r1, r2
    lsl	r1, r1, #4
    bl	F_0801ABF0
    b	.L_skip_125
.L_skip_121:
    ldr	r4, [sp, #124]
    ldr	r5, [sp, #88]
    add	r1, r4, r5
    movs	r0, #1
    ldrb	r7, [r1, #0]
    orr	r0, r7
    strb	r0, [r1, #0]
    b	.L_skip_125
.L_skip_128:
    ldr	r1, [sp, #124]
    ldr	r2, [sp, #88]
    add	r0, r1, r2
    movs	r1, #2
    ldrb	r3, [r0, #0]
    orr	r1, r3
    strb	r1, [r0, #0]
    b	.L_skip_125
.L_skip_126:
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_125
    ldr	r4, [sp, #92]
    cmp	r4, #5
    bne	.L_skip_125
    add	r1, r6, #0
    movs	r5, #128
    lsl	r5, r5, #8
    add	r0, r5, #0
    ldr	r7, [sp, #80]
    and	r7, r0
    cmp	r7, #0
    beq	.L_skip_134
    ldr	r3, =0x9C800000
    b	.L_skip_135
    .ltorg
.L_skip_134:
    movs	r3, #228
    lsl	r3, r3, #21
.L_skip_135:
    orr	r3, r1
    add	r0, r6, #0
    movs	r1, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r6, #0
    movs	r2, #128
    and	r0, r2
    asr	r0, r0, #7
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r4
    add	r1, r1, r0
    ldr	r5, =PlayerDuelData
    add	r1, r1, r5
    ldr	r1, [r1, #48]
    lsr	r1, r1, #12
    lsl	r1, r1, #24
    lsr	r1, r1, #16
    orr	r1, r6
    ldr	r0, [sp, #84]
    movs	r7, #127
    and	r0, r7
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    ldr	r0, [sp, #84]
    movs	r4, #128
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r5
    add	r2, r2, r0
    ldr	r7, =PlayerDuelData
    add	r2, r2, r7
    ldr	r2, [r2, #48]
    lsr	r2, r2, #12
    lsl	r2, r2, #24
    ldr	r4, [sp, #84]
    lsl	r0, r4, #16
    orr	r0, r2
    orr	r1, r0
    add	r0, r3, #0
    bl	F_080314B4
    b	.L_skip_125
    .ltorg
.L_skip_130:
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_125
    ldr	r5, [sp, #92]
    cmp	r5, #0
    bne	.L_skip_119
    ldr	r0, [sp, #88]
    movs	r1, #1
    and	r0, r1
    lsl	r0, r0, #31
    movs	r1, #228
    lsl	r1, r1, #21
    orr	r1, r6
    orr	r0, r1
    ldr	r1, [r2, #48]
    lsr	r1, r1, #12
    lsl	r1, r1, #24
    lsr	r1, r1, #16
    orr	r1, r6
    ldr	r2, [sp, #84]
    and	r2, r7
    lsl	r3, r2, #2
    add	r3, r3, r2
    lsl	r3, r3, #4
    ldr	r2, [sp, #84]
    and	r4, r2
    lsr	r2, r4, #7
    mov	r4, r8
    mul	r4, r2
    add	r2, r4, #0
    add	r3, r3, r2
    add	r3, r9
    ldr	r3, [r3, #48]
    lsr	r3, r3, #12
    lsl	r3, r3, #24
    ldr	r5, [sp, #84]
    lsl	r2, r5, #16
    orr	r2, r3
    orr	r1, r2
    bl	F_080314B4
.L_skip_125:
    ldr	r7, [sp, #92]
    cmp	r7, #0
    bne	.L_skip_119
    ldr	r1, [sp, #88]
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    add	r0, r1, #0
    mul	r0, r2
    ldr	r3, =PlayerDuelData
    add	r0, r0, r3
    ldrh	r1, [r0, #16]
    add	r1, #1
    strh	r1, [r0, #16]
.L_skip_119:
    movs	r2, #127
    add	r0, r6, #0
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r6, #0
    movs	r4, #128
    and	r0, r4
    asr	r0, r0, #7
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r5
    add	r1, r1, r0
    ldr	r7, =PlayerDuelData
    add	r1, r1, r7
    add	r0, r1, #0
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #17
    bne	.L_skip_88
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r2, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_88
    movs	r0, #255
    mov	r8, r0
    movs	r7, #5
    ldr	r0, =PlayerDuelData
    movs	r1, #11
    ldr	r2, [sp, #88]
    mul	r1, r2
    add	r0, r0, r1
    ldr	r3, =0x00005615
    add	r5, r0, r3
.L_loop_5:
    ldrb	r4, [r5, #0]
    cmp	r4, #255
    beq	.L_skip_136
    add	r0, r4, #0
    movs	r1, #127
    and	r0, r1
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_136
    add	r0, r4, #0
    ldr	r1, =0x00001843
    movs	r2, #32
    movs	r3, #131
    lsl	r3, r3, #1
    bl	F_08010724
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_136
    mov	r8, r4
.L_skip_136:
    add	r5, #1
    add	r7, #1
    cmp	r7, #9
    bgt	.L_skip_137
    mov	r2, r8
    cmp	r2, #255
    beq	.L_loop_5
.L_skip_137:
    mov	r3, r8
    cmp	r3, #255
    beq	.L_skip_88
    movs	r2, #1
    ldr	r4, [sp, #88]
    lsl	r2, r4
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r0, #14
    str	r0, [sp, #0]
    movs	r5, #1
    str	r5, [sp, #4]
    ldr	r0, =CARD_MOKEY_MOKEY
    add	r1, r6, #0
    movs	r3, #1
    bl	ShowConfirmationPrompt
    cmp	r0, #0
    beq	.L_skip_88
    ldr	r0, [sp, #88]
    mov	r1, r8
    bl	F_0801AA84
    movs	r0, #54
    cmp	r4, #0
    beq	.L_skip_138
    ldr	r0, =0x00008036
.L_skip_138:
    ldr	r1, =0x00001843
    movs	r2, #1
    bl	DrawDialogueNumber
.L_skip_88:
    movs	r7, #1
    add	sl, r7
    ldr	r2, =UnkRam_020214E0
    ldr	r1, =UnkRam_02022244 - UnkRam_020214E0
    add	r0, r2, r1
    ldrb	r0, [r0, #0]
    cmp	sl, r0
    bge	.L_F_08017ED2
    bl	.L_F_08016C36
.L_F_08017ED2:
    movs	r2, #0
    mov	sl, r2
.L_loop_9:
    movs	r7, #5
    mov	r3, sl
    add	r3, #1
    str	r3, [sp, #128]
.L_loop_6:
    movs	r0, #11
    mov	r4, sl
    mul	r4, r0
    add	r0, r4, #0
    add	r0, r7, r0
    ldr	r5, =PlayerDuelData
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r6, [r0, #0]
    cmp	r6, #255
    bne	.L_skip_139
    b	.L_skip_140
.L_skip_139:
    movs	r0, #127
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r6, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r4, r1, r5
    add	r0, r4, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_141
    b	.L_skip_140
.L_skip_141:
    add	r0, r6, #0
    movs	r1, #31
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_142
    b	.L_skip_140
.L_skip_142:
    add	r0, r6, #0
    movs	r1, #32
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_143
    b	.L_skip_140
.L_skip_143:
    add	r0, r6, #0
    bl	F_08015D88
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_144
    b	.L_skip_140
.L_skip_144:
    ldr	r1, =card_number_to_id
    ldrh	r4, [r4, #36]
    lsl	r0, r4, #17
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_FATAL_ABACUS
    cmp	r1, r0
    beq	.L_skip_145
    cmp	r1, r0
    bgt	.L_skip_146
    ldr	r0, =CARD_MAGICAL_THORN
    cmp	r1, r0
    beq	.L_skip_147
    add	r0, #91
    cmp	r1, r0
    beq	.L_skip_148
    b	.L_skip_140
    .ltorg
.L_skip_146:
    ldr	r0, =CARD_SOUL_ABSORPTION
    cmp	r1, r0
    beq	.L_skip_149
    cmp	r1, r0
    bgt	.L_skip_150
    ldr	r0, =CARD_COFFIN_SELLER
    cmp	r1, r0
    beq	.L_skip_151
    b	.L_skip_140
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_150:
    ldr	r0, =CARD_BACKFIRE
    cmp	r1, r0
    bne	.L_skip_152
    b	.L_skip_153
.L_skip_152:
    b	.L_skip_140
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_147:
    movs	r0, #1
    mov	r3, sl
    sub	r5, r0, r3
    ldr	r0, [sp, #132]
    add	r4, r0, r5
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    bne	.L_skip_154
    b	.L_skip_140
.L_skip_154:
    mov	r0, sl
    add	r1, r6, #0
    bl	F_0801AA84
    ldrb	r0, [r4, #0]
    lsl	r1, r0, #5
    sub	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r0
    lsl	r1, r1, #2
    add	r0, r5, #0
    bl	F_0801ABF0
    b	.L_skip_140
.L_skip_148:
    ldr	r1, [sp, #136]
    ldrb	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_skip_155
    ldrb	r0, [r1, #1]
    cmp	r0, #0
    beq	.L_skip_140
.L_skip_155:
    mov	r0, sl
    add	r1, r6, #0
    bl	F_0801AA84
    ldr	r1, [sp, #136]
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #2
    ldr	r2, [sp, #136]
    ldrb	r2, [r2, #0]
    add	r0, r0, r2
    lsl	r1, r0, #4
    sub	r1, r1, r0
    lsl	r1, r1, #2
    movs	r0, #0
    bl	F_0801ABF0
    ldr	r3, [sp, #136]
    ldrb	r1, [r3, #1]
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r1, r0, #4
    sub	r1, r1, r0
    b	.L_skip_156
.L_skip_145:
    ldr	r1, [sp, #140]
    ldrb	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_skip_157
    ldrb	r0, [r1, #1]
    cmp	r0, #0
    beq	.L_skip_140
.L_skip_157:
    mov	r0, sl
    add	r1, r6, #0
    bl	F_0801AA84
    ldr	r4, [sp, #140]
    ldrb	r0, [r4, #0]
    lsl	r1, r0, #5
    sub	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r0
    lsl	r1, r1, #2
    movs	r0, #0
    bl	F_0801ABF0
    ldrb	r0, [r4, #1]
    lsl	r1, r0, #5
    sub	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r0
.L_skip_156:
    lsl	r1, r1, #2
    movs	r0, #1
    bl	F_0801ABF0
    b	.L_skip_140
.L_skip_151:
    movs	r0, #1
    mov	r5, sl
    sub	r4, r0, r5
    ldr	r1, [sp, #144]
    add	r0, r1, r4
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_140
    mov	r0, sl
    add	r1, r6, #0
    bl	F_0801AA84
    add	r0, r4, #0
    movs	r1, #150
    lsl	r1, r1, #1
    bl	F_0801ABF0
    b	.L_skip_140
.L_skip_149:
    ldr	r2, [sp, #148]
    ldrb	r0, [r2, #1]
    ldrb	r3, [r2, #0]
    add	r0, r3, r0
    cmp	r0, #0
    ble	.L_skip_140
    mov	r0, sl
    add	r1, r6, #0
    bl	F_0801AA84
    ldr	r4, [sp, #148]
    ldrb	r0, [r4, #1]
    ldrb	r5, [r4, #0]
    add	r0, r5, r0
    lsl	r1, r0, #5
    sub	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r0
    lsl	r1, r1, #2
    mov	r0, sl
    bl	F_0801AD6C
    b	.L_skip_140
.L_skip_153:
    ldr	r0, [sp, #152]
    add	r0, sl
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_140
    mov	r0, sl
    add	r1, r6, #0
    bl	F_0801AA84
    movs	r0, #1
    mov	r1, sl
    sub	r0, r0, r1
    movs	r1, #250
    lsl	r1, r1, #1
    bl	F_0801ABF0
.L_skip_140:
    add	r7, #1
    cmp	r7, #9
    bgt	.L_skip_158
    b	.L_loop_6
.L_skip_158:
    ldr	r0, [sp, #124]
    add	r0, sl
    ldrb	r0, [r0, #0]
    cmp	r0, #3
    beq	.L_skip_159
    b	.L_skip_160
.L_skip_159:
    movs	r6, #0
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, sl
    mul	r0, r3
    ldr	r2, =PlayerDuelData
    add	r0, r0, r2
    ldrb	r4, [r0, #27]
    lsr	r2, r4, #7
    movs	r1, #63
    ldrb	r0, [r0, #28]
    and	r1, r0
    lsl	r1, r1, #1
    orr	r1, r2
    ldr	r5, =PlayerDuelData
    mov	r9, r5
    cmp	r6, r1
    bge	.L_skip_161
    mov	r7, r9
    mov	r8, r3
    ldr	r5, [sp, #72]
    movs	r0, #127
    and	r5, r0
    movs	r1, #128
    str	r1, [sp, #108]
    ldr	r2, [sp, #72]
    lsr	r0, r2, #7
    mov	r3, r8
    mul	r3, r0
    mov	r9, r3
.L_loop_7:
    mov	r4, r8
    mov	r0, sl
    mul	r0, r4
    add	r0, r6, r0
    ldr	r2, =UnkRam_02024A74 - PlayerDuelData
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    add	r0, r4, #0
    movs	r3, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r4, #0
    ldr	r2, [sp, #108]
    and	r0, r2
    asr	r0, r0, #7
    mov	r3, r8
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r7
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldr	r1, =CARD_THEINEN_THE_GREAT_SPHINX
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_162
    mov	r0, sl
    add	r1, r4, #0
    movs	r2, #12
    bl	F_08031174
    cmp	r0, #0
    beq	.L_skip_162
    mov	r2, sl
    lsl	r0, r2, #31
    movs	r1, #193
    lsl	r1, r1, #21
    orr	r1, r4
    orr	r0, r1
    lsl	r1, r5, #2
    add	r1, r1, r5
    lsl	r1, r1, #4
    add	r1, r9
    add	r1, r1, r7
    ldr	r1, [r1, #48]
    lsr	r1, r1, #12
    lsl	r1, r1, #24
    lsr	r1, r1, #16
    orr	r1, r4
    ldr	r2, =0xFFFF0000
    orr	r1, r2
    bl	F_080234F4
    ldr	r1, [sp, #124]
    add	r1, sl
    movs	r0, #4
    ldrb	r3, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
.L_skip_162:
    add	r6, #1
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, sl
    mul	r0, r3
    ldr	r4, =PlayerDuelData
    add	r0, r0, r4
    ldrb	r1, [r0, #27]
    lsr	r2, r1, #7
    movs	r1, #63
    ldrb	r0, [r0, #28]
    and	r1, r0
    lsl	r1, r1, #1
    orr	r1, r2
    cmp	r6, r1
    bge	.L_skip_161
    ldr	r0, [sp, #124]
    add	r0, sl
    ldrb	r0, [r0, #0]
    cmp	r0, #3
    bls	.L_loop_7
.L_skip_161:
    ldr	r0, [sp, #124]
    add	r0, sl
    ldrb	r0, [r0, #0]
    cmp	r0, #3
    bhi	.L_skip_160
    movs	r6, #0
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mov	r0, sl
    mul	r0, r1
    ldr	r2, =PlayerDuelData
    add	r0, r0, r2
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    bge	.L_skip_160
    add	r7, r2, #0
    add	r3, r1, #0
    ldr	r5, [sp, #72]
    movs	r4, #127
    and	r5, r4
    movs	r0, #128
    mov	r9, r0
    ldr	r1, [sp, #72]
    lsr	r0, r1, #7
    add	r2, r0, #0
    mul	r2, r3
    mov	r8, r2
.L_loop_8:
    mov	r0, sl
    mul	r0, r3
    add	r0, r6, r0
    ldr	r4, =0x000028A4
    add	r1, r7, r4
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    add	r0, r4, #0
    movs	r1, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r4, #0
    mov	r2, r9
    and	r0, r2
    asr	r0, r0, #7
    mul	r0, r3
    add	r1, r1, r0
    add	r1, r1, r7
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldr	r1, =CARD_THEINEN_THE_GREAT_SPHINX
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_163
    mov	r0, sl
    add	r1, r4, #0
    movs	r2, #12
    str	r3, [sp, #156]
    bl	F_08031174
    ldr	r3, [sp, #156]
    cmp	r0, #0
    beq	.L_skip_163
    mov	r2, sl
    lsl	r0, r2, #31
    movs	r1, #195
    lsl	r1, r1, #21
    orr	r1, r4
    orr	r0, r1
    lsl	r1, r5, #2
    add	r1, r1, r5
    lsl	r1, r1, #4
    add	r1, r8
    add	r1, r1, r7
    ldr	r1, [r1, #48]
    lsr	r1, r1, #12
    lsl	r1, r1, #24
    lsr	r1, r1, #16
    orr	r1, r4
    ldr	r2, =0xFFFF0000
    orr	r1, r2
    bl	F_080234F4
    ldr	r1, [sp, #124]
    add	r1, sl
    movs	r0, #4
    ldrb	r4, [r1, #0]
    orr	r0, r4
    strb	r0, [r1, #0]
    ldr	r3, [sp, #156]
.L_skip_163:
    add	r6, #1
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mov	r0, sl
    mul	r0, r1
    ldr	r1, =PlayerDuelData
    add	r0, r0, r1
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    bge	.L_skip_160
    ldr	r0, [sp, #124]
    add	r0, sl
    ldrb	r0, [r0, #0]
    cmp	r0, #3
    bls	.L_loop_8
.L_skip_160:
    ldr	r2, [sp, #128]
    mov	sl, r2
    cmp	r2, #1
    bgt	.L_skip_164
    b	.L_loop_9
.L_skip_164:
    ldr	r3, [sp, #56]
    cmp	r3, #0
    beq	.L_skip_165
    ldr	r0, [sp, #52]
    bl	F_0802D23C
.L_skip_165:
    ldr	r0, =UnkRam_020214E0
    ldr	r4, =UnkRam_02022244 - UnkRam_020214E0
    add	r2, r0, r4
    movs	r1, #0
    strb	r1, [r2, #0]
    ldr	r5, =0x00000964
    add	r0, r0, r5
    movs	r1, #128
    lsl	r1, r1, #1
    bl	FastClearMemory
    ldr	r0, =EffectContext
    movs	r7, #192
    lsl	r7, r7, #2
    add	r0, r0, r7
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_166
    b	.L_F_0801846E
.L_skip_166:
    ldr	r0, [sp, #64]
    cmp	r0, #0
    beq	.L_skip_167
    ldr	r5, =PlayerDuelData
    ldr	r1, =UnkRam_0202787E - PlayerDuelData
    add	r0, r5, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    movs	r2, #127
    mov	r8, r2
    ldr	r1, [sp, #72]
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    movs	r3, #128
    mov	r9, r3
    ldr	r4, [sp, #72]
    lsr	r1, r4, #7
    ldr	r6, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r6
    add	r2, r2, r1
    add	r2, r2, r5
    ldr	r2, [r2, #48]
    lsr	r2, r2, #12
    lsl	r2, r2, #24
    lsr	r2, r2, #16
    orr	r2, r4
    ldr	r7, [sp, #76]
    lsl	r4, r7, #24
    add	r3, r7, #0
    mov	r1, r8
    and	r3, r1
    lsl	r1, r3, #2
    add	r1, r1, r3
    lsl	r1, r1, #4
    add	r3, r7, #0
    mov	r7, r9
    and	r3, r7
    asr	r3, r3, #7
    mul	r3, r6
    add	r1, r1, r3
    add	r1, r1, r5
    ldr	r1, [r1, #48]
    lsr	r1, r1, #12
    lsl	r1, r1, #24
    lsr	r4, r4, #8
    orr	r4, r1
    orr	r2, r4
    movs	r1, #13
    bl	F_08059478
    b	.L_F_0801846E
    .ltorg
.L_skip_167:
    ldr	r0, [sp, #60]
    cmp	r0, #0
    beq	.L_skip_168
    ldr	r5, =PlayerDuelData
    ldr	r1, =UnkRam_0202787E - PlayerDuelData
    add	r0, r5, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    movs	r2, #127
    mov	r8, r2
    ldr	r1, [sp, #72]
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    movs	r3, #128
    mov	r9, r3
    ldr	r4, [sp, #72]
    lsr	r1, r4, #7
    ldr	r6, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r6
    add	r2, r2, r1
    add	r2, r2, r5
    ldr	r2, [r2, #48]
    lsr	r2, r2, #12
    lsl	r2, r2, #24
    lsr	r2, r2, #16
    orr	r2, r4
    ldr	r7, [sp, #76]
    lsl	r4, r7, #24
    add	r3, r7, #0
    mov	r1, r8
    and	r3, r1
    lsl	r1, r3, #2
    add	r1, r1, r3
    lsl	r1, r1, #4
    add	r3, r7, #0
    mov	r7, r9
    and	r3, r7
    asr	r3, r3, #7
    mul	r3, r6
    add	r1, r1, r3
    add	r1, r1, r5
    ldr	r1, [r1, #48]
    lsr	r1, r1, #12
    lsl	r1, r1, #24
    lsr	r4, r4, #8
    orr	r4, r1
    orr	r2, r4
    movs	r1, #12
    bl	F_08059478
    b	.L_F_0801846E
    .ltorg
.L_skip_168:
    ldr	r0, [sp, #68]
    cmp	r0, #0
    beq	.L_F_0801846E
    ldr	r5, =PlayerDuelData
    ldr	r1, =UnkRam_0202787E - PlayerDuelData
    add	r0, r5, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    movs	r2, #127
    mov	r8, r2
    ldr	r1, [sp, #72]
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    movs	r3, #128
    mov	r9, r3
    ldr	r4, [sp, #72]
    lsr	r1, r4, #7
    ldr	r6, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r6
    add	r2, r2, r1
    add	r2, r2, r5
    ldr	r2, [r2, #48]
    lsr	r2, r2, #12
    lsl	r2, r2, #24
    lsr	r2, r2, #16
    orr	r2, r4
    ldr	r7, [sp, #76]
    lsl	r4, r7, #24
    add	r3, r7, #0
    mov	r1, r8
    and	r3, r1
    lsl	r1, r3, #2
    add	r1, r1, r3
    lsl	r1, r1, #4
    add	r3, r7, #0
    mov	r7, r9
    and	r3, r7
    asr	r3, r3, #7
    mul	r3, r6
    add	r1, r1, r3
    add	r1, r1, r5
    ldr	r1, [r1, #48]
    lsr	r1, r1, #12
    lsl	r1, r1, #24
    lsr	r4, r4, #8
    orr	r4, r1
    orr	r2, r4
    movs	r1, #14
    bl	F_08059478
.L_F_0801846E:
    add	sp, #160
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
