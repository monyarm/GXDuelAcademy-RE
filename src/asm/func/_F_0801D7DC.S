.file "_F_0801D7DC.S"
.thumb
F_0801D7DC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    ldr	r0, =UnkRam_020214E0
    ldrh	r0, [r0, #0]
    lsr	r4, r0, #15
    ldr	r2, =PlayerDuelData
    ldr	r0, =UnkRam_0202787E - PlayerDuelData
    add	r3, r2, r0
    movs	r0, #29
    neg	r0, r0
    ldrb	r1, [r3, #0]
    and	r0, r1
    movs	r1, #24
    orr	r0, r1
    strb	r0, [r3, #0]
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r3, r4, #0
    mul	r3, r0
    add	r1, r3, r2
    ldr	r5, =0x00002AA8
    add	r1, r1, r5
    ldr	r0, =0xFFFFC07F
    ldrh	r7, [r1, #0]
    and	r0, r7
    strh	r0, [r1, #0]
    ldr	r0, =UnkRam_02024CFA - PlayerDuelData
    add	r2, r2, r0
    add	r3, r3, r2
    movs	r1, #255
    movs	r2, #63
    mov	r9, r2
.L_loop:
    ldrb	r0, [r3, #0]
    orr	r0, r1
    strb	r0, [r3, #0]
    add	r3, #1
    movs	r5, #1
    neg	r5, r5
    add	r9, r5
    mov	r7, r9
    cmp	r7, #0
    bge	.L_loop
    ldr	r0, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    add	r1, r4, #0
    mul	r1, r3
    add	r1, r1, r0
    ldr	r0, =0x00002AEB
    add	r2, r1, r0
    movs	r0, #3
    neg	r0, r0
    ldrb	r4, [r2, #0]
    and	r0, r4
    strb	r0, [r2, #0]
    ldr	r5, =0x00002AF1
    add	r1, r1, r5
    movs	r0, #9
    neg	r0, r0
    ldrb	r7, [r1, #0]
    and	r0, r7
    strb	r0, [r1, #0]
    movs	r0, #0
    mov	r9, r0
.L_loop_7:
    ldr	r7, =PlayerDuelData
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r9
    mul	r0, r1
    add	r6, r0, r7
    ldr	r3, =0x00002AA4
    add	r2, r6, r3
    movs	r4, #9
    neg	r4, r4
    add	r0, r4, #0
    ldrb	r5, [r2, #0]
    and	r0, r5
    movs	r3, #113
    neg	r3, r3
    add	r1, r3, #0
    and	r0, r1
    strb	r0, [r2, #0]
    ldr	r4, =0x00002AF0
    add	r5, r6, r4
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #30
    cmp	r0, #0
    bge	.L_skip
    ldr	r2, =0x00002AEF
    add	r4, r6, r2
    ldrb	r3, [r4, #0]
    lsr	r0, r3, #4
    movs	r2, #1
    and	r2, r1
    lsl	r2, r2, #4
    orr	r2, r0
    add	r2, #1
    movs	r0, #15
    add	r1, r2, #0
    and	r1, r0
    lsl	r1, r1, #4
    and	r0, r3
    orr	r0, r1
    strb	r0, [r4, #0]
    lsr	r2, r2, #4
    movs	r3, #1
    and	r2, r3
    movs	r4, #2
    neg	r4, r4
    add	r0, r4, #0
    ldrb	r1, [r5, #0]
    and	r0, r1
    orr	r0, r2
    strb	r0, [r5, #0]
.L_skip:
    ldr	r3, =0x00002AEB
    add	r2, r6, r3
    movs	r1, #65
    neg	r1, r1
    add	r0, r1, #0
    ldrb	r4, [r2, #0]
    and	r0, r4
    strb	r0, [r2, #0]
    ldr	r0, =0x00002AEE
    add	r2, r6, r0
    add	r0, r1, #0
    ldrb	r3, [r2, #0]
    and	r0, r3
    strb	r0, [r2, #0]
    ldr	r4, =0xFFFFF87F
    add	r0, r4, #0
    ldrh	r3, [r2, #0]
    and	r0, r3
    strh	r0, [r2, #0]
    ldrb	r4, [r5, #0]
    and	r1, r4
    movs	r0, #127
    and	r1, r0
    strb	r1, [r5, #0]
    ldr	r5, =0x00002AF1
    add	r1, r6, r5
    movs	r2, #17
    neg	r2, r2
    add	r0, r2, #0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    movs	r6, #0
    mov	r4, r9
    add	r4, #1
    str	r4, [sp, #0]
    mov	sl, r7
    ldr	r5, =card_number_to_id
    mov	r8, r5
.L_loop_2:
    movs	r0, #11
    mov	r7, r9
    mul	r7, r0
    add	r0, r7, #0
    add	r0, r6, r0
    ldr	r1, =TargetSelect - PlayerDuelData
    add	r1, sl
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_2
    add	r0, r4, #0
    movs	r1, #5
    bl	F_0800E194
    add	r0, r4, #0
    movs	r1, #6
    bl	F_0800E194
    add	r0, r4, #0
    movs	r1, #25
    bl	F_0800E194
    add	r0, r4, #0
    movs	r1, #24
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_3
    add	r0, r4, #0
    movs	r1, #24
    bl	F_0800E194
    add	r0, r4, #0
    movs	r1, #25
    bl	F_0800E178
.L_skip_3:
    movs	r1, #127
    and	r1, r4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r4, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    mov	r3, sl
    add	r5, r0, r3
    add	r3, r5, #0
    add	r3, #52
    ldrb	r2, [r3, #0]
    lsl	r1, r2, #27
    lsr	r0, r1, #29
    cmp	r0, #0
    beq	.L_skip_4
    add	r1, r0, #0
    sub	r1, #1
    movs	r0, #7
    and	r1, r0
    lsl	r1, r1, #2
    movs	r7, #29
    neg	r7, r7
    add	r0, r7, #0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #0]
.L_skip_4:
    add	r0, r4, #0
    bl	F_0800EED8
    ldrh	r5, [r5, #36]
    lsl	r0, r5, #17
    lsr	r0, r0, #16
    add	r0, r8
    ldr	r1, =CARD_THEINEN_THE_GREAT_SPHINX
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_2
    add	r0, r4, #0
    movs	r1, #19
    bl	F_0800E194
.L_skip_2:
    add	r6, #1
    cmp	r6, #4
    ble	.L_loop_2
    movs	r6, #5
    ldr	r5, =PlayerDuelData
    ldr	r7, =card_stats
.L_loop_3:
    movs	r0, #11
    mov	r1, r9
    mul	r1, r0
    add	r0, r1, #0
    add	r0, r6, r0
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_5
    add	r0, r4, #0
    movs	r1, #5
    bl	F_0800E194
    add	r0, r4, #0
    movs	r1, #6
    bl	F_0800E194
    movs	r1, #127
    and	r1, r4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r4, #7
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r3
    add	r0, r0, r1
    add	r2, r0, r5
    ldrh	r1, [r2, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r7
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bgt	.L_skip_5
    cmp	r0, #21
    blt	.L_skip_5
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_5
    add	r0, r4, #0
    movs	r1, #30
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_5
    add	r0, r4, #0
    movs	r1, #30
    bl	F_0800E178
.L_skip_5:
    add	r6, #1
    cmp	r6, #10
    ble	.L_loop_3
    movs	r6, #0
    ldr	r3, =PlayerDuelData
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	r1, r9
    mul	r1, r2
    add	r1, r1, r3
    ldrb	r4, [r1, #27]
    lsr	r2, r4, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    mov	sl, r3
    cmp	r6, r0
    bge	.L_skip_6
    mov	r8, sl
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mov	r7, r9
    mul	r7, r0
    add	r5, r7, r3
.L_loop_4:
    add	r0, r6, r7
    ldr	r1, =UnkRam_02024A74 - PlayerDuelData
    add	r1, r8
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_7
    add	r0, r4, #0
    movs	r1, #5
    bl	F_0800E194
    add	r0, r4, #0
    movs	r1, #6
    bl	F_0800E194
.L_skip_7:
    add	r6, #1
    ldrb	r0, [r5, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r2, [r5, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_loop_4
.L_skip_6:
    movs	r6, #0
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r9
    mul	r0, r3
    add	r0, sl
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    bge	.L_skip_8
    ldr	r7, =PlayerDuelData
    add	r0, r3, #0
    mov	r5, r9
    mul	r5, r0
    add	r4, r5, r7
    mov	r8, r4
    mov	sl, r7
.L_loop_5:
    add	r0, r6, r5
    ldr	r2, =UnkRam_02024AF4 - PlayerDuelData
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_9
    add	r0, r4, #0
    movs	r1, #5
    bl	F_0800E194
    add	r0, r4, #0
    movs	r1, #6
    bl	F_0800E194
.L_skip_9:
    add	r6, #1
    mov	r3, r8
    ldrh	r3, [r3, #28]
    lsl	r0, r3, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop_5
.L_skip_8:
    movs	r6, #0
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r9
    mul	r0, r4
    add	r0, sl
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    bge	.L_skip_10
    ldr	r5, =PlayerDuelData
    mov	r8, r5
    add	r0, r4, #0
    mov	r5, r9
    mul	r5, r0
    mov	r0, r8
    add	r7, r5, r0
.L_loop_6:
    add	r0, r6, r5
    ldr	r1, =UnkRam_02024B74 - PlayerDuelData
    add	r1, r8
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_11
    add	r0, r4, #0
    movs	r1, #5
    bl	F_0800E194
    add	r0, r4, #0
    movs	r1, #6
    bl	F_0800E194
.L_skip_11:
    add	r6, #1
    ldr	r0, [r7, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop_6
.L_skip_10:
    ldr	r1, [sp, #0]
    mov	r9, r1
    cmp	r1, #1
    bgt	.L_skip_12
    b	.L_loop_7
.L_skip_12:
    ldr	r1, =UnkRam_020214E0
    movs	r2, #145
    lsl	r2, r2, #4
    add	r1, r1, r2
    movs	r0, #33
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    b	F_0801DBB4
    .ltorg
