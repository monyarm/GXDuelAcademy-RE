.file "_F_0807DFB0.S"
.thumb
F_0807DFB0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #28
    bl	F_08008CF4
    lsl	r5, r0, #16
    lsr	r0, r5, #16
    add	r4, r0, #0
    bl	F_08008C6C
    mov	sl, r0
    movs	r0, #0
    str	r0, [sp, #4]
    movs	r1, #0
    str	r1, [sp, #8]
    movs	r0, #127
    add	r1, r4, #0
    and	r1, r0
    cmp	r1, #0
    beq	.L_skip
    cmp	r1, #5
    bne	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    b	.L_skip_4
.L_loop:
    add	r0, r6, #0
    bl	F_08008ED8
    lsl	r0, r0, #16
    ldr	r3, =field_positions_6
    lsl	r2, r0, #8
    lsr	r2, r2, #21
    lsr	r0, r0, #24
    sub	r0, #1
    lsl	r1, r0, #3
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r2, r2, r1
    add	r4, r2, r3
    add	r3, #4
    add	r2, r2, r3
    lsl	r0, r0, #1
    movs	r3, #131
    lsl	r3, r3, #1
    add	r1, r3, #0
    sub	r1, r1, r0
    lsl	r1, r1, #16
    lsr	r5, r1, #16
    ldrh	r2, [r2, #0]
    lsl	r0, r2, #16
    ldrh	r4, [r4, #0]
    orr	r0, r4
    movs	r7, #128
    lsl	r7, r7, #3
    add	r1, r7, #0
    orr	r5, r1
    movs	r1, #64
    add	r2, r5, #0
    bl	F_080E2DF4
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    mov	r0, sl
    cmp	r0, #255
    beq	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    movs	r0, #128
    and	r4, r0
    lsl	r0, r4, #24
    lsr	r0, r0, #31
    str	r0, [sp, #12]
    lsr	r5, r5, #24
    mov	sl, r5
    movs	r0, #127
    mov	r1, sl
    and	r1, r0
    mov	sl, r1
    ldr	r2, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    ldr	r3, [sp, #12]
    mul	r0, r3
    add	r0, r0, r2
    ldr	r7, =0x00002AEA
    add	r0, r0, r7
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    asr	r0, r1
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_8
    b	.L_skip_4
.L_skip_8:
    movs	r0, #0
    str	r0, [sp, #0]
.L_loop_4:
    movs	r1, #1
    ldr	r0, [sp, #0]
    and	r0, r1
    lsl	r6, r0, #7
    movs	r1, #0
    mov	r8, r1
.L_loop_3:
    movs	r0, #0
    mov	r2, r8
    cmp	r2, #4
    ble	.L_skip_9
    movs	r0, #5
.L_skip_9:
    mov	r3, r8
    sub	r1, r3, r0
    orr	r6, r0
    lsl	r0, r6, #24
    lsl	r1, r1, #24
    lsr	r0, r0, #8
    orr	r0, r1
    lsr	r6, r0, #16
    add	r0, r6, #0
    bl	F_08008C6C
    movs	r2, #127
    and	r2, r0
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r4, r1, #4
    movs	r1, #128
    and	r1, r0
    asr	r1, r1, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r0
    add	r0, r4, r1
    ldr	r7, =PlayerDuelData
    add	r3, r0, r7
    ldrh	r2, [r3, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    ldr	r7, =card_number_to_id
    add	r0, r0, r7
    ldrh	r2, [r0, #0]
    ldr	r0, =CARD_GROUND_COLLAPSE
    cmp	r2, r0
    beq	.L_skip_10
    ldr	r0, =CARD_OJAMA_KING
    cmp	r2, r0
    bne	.L_skip_11
.L_skip_10:
    add	r0, r3, #0
    add	r0, #62
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    mov	r9, r0
    movs	r5, #0
    cmp	r5, r9
    bge	.L_skip_11
    movs	r0, #128
    mov	ip, r0
    ldr	r0, =UnkRam_02022290
    ldr	r2, [sp, #12]
    lsl	r2, r2, #7
    str	r2, [sp, #24]
    add	r0, r1, r0
    add	r4, r4, r0
.L_loop_2:
    ldrb	r0, [r4, #0]
    mov	r1, ip
    and	r1, r0
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    movs	r2, #127
    and	r2, r0
    lsl	r2, r2, #8
    ldr	r0, [sp, #24]
    movs	r3, #0
    orr	r0, r3
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    mov	r7, sl
    lsl	r3, r7, #8
    orr	r1, r2
    orr	r0, r3
    cmp	r1, r0
    bne	.L_skip_12
    b	.L_loop
.L_skip_12:
    add	r4, #2
    add	r5, #1
    cmp	r5, r9
    blt	.L_loop_2
.L_skip_11:
    movs	r0, #0
    cmp	r0, #0
    bne	.L_skip_5
    movs	r1, #1
    add	r8, r1
    mov	r2, r8
    cmp	r2, #9
    ble	.L_loop_3
    ldr	r3, [sp, #0]
    add	r3, #1
    str	r3, [sp, #0]
    cmp	r3, #1
    ble	.L_loop_4
.L_skip_5:
    ldr	r3, =field_positions_6
    ldr	r0, =DuelFieldState
    add	r4, r0, #0
    add	r4, #40
    add	r0, #41
    ldrb	r2, [r0, #0]
    sub	r2, #1
    lsl	r1, r2, #3
    add	r1, r1, r2
    ldrb	r4, [r4, #0]
    add	r1, r4, r1
    lsl	r1, r1, #3
    add	r4, r1, r3
    add	r3, #4
    add	r1, r1, r3
    lsl	r2, r2, #1
    movs	r7, #131
    lsl	r7, r7, #1
    add	r0, r7, #0
    sub	r0, r0, r2
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    ldrh	r1, [r1, #0]
    lsl	r0, r1, #16
    ldrh	r4, [r4, #0]
    orr	r0, r4
    movs	r2, #128
    lsl	r2, r2, #3
    add	r1, r2, #0
    orr	r5, r1
    movs	r1, #64
    add	r2, r5, #0
    bl	F_080E2DF4
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    mov	r7, sl
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r7
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #62
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    mov	r9, r0
    cmp	r0, #0
    bne	.L_skip_13
    b	.L_skip_4
.L_skip_13:
    movs	r0, #0
    str	r0, [sp, #0]
    ldr	r1, [sp, #4]
    cmp	r1, r9
    blt	.L_skip_14
    b	.L_skip_15
.L_skip_14:
    ldr	r2, =PlayerDuelData
    mov	r8, r2
    ldr	r3, [sp, #0]
    lsl	r2, r3, #1
    movs	r6, #127
    mov	r1, sl
    and	r1, r6
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r5, r0, #4
    add	r2, r2, r5
    movs	r7, #128
    mov	r0, sl
    and	r0, r7
    asr	r0, r0, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mov	ip, r1
    mov	r4, ip
    mul	r4, r0
    add	r2, r2, r4
    mov	r0, r8
    add	r0, #64
    add	r2, r2, r0
    ldrh	r0, [r2, #0]
    lsl	r1, r0, #16
    cmp	r1, #0
    bne	.L_skip_16
    b	.L_skip_17
.L_skip_16:
    lsr	r1, r1, #24
    str	r1, [sp, #16]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    add	r3, r0, #0
    and	r3, r6
    lsl	r1, r3, #2
    add	r1, r1, r3
    lsl	r1, r1, #4
    and	r0, r7
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r8
    ldrh	r2, [r1, #50]
    lsl	r0, r2, #20
    lsr	r6, r0, #24
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r2, r0, #24
    ldr	r1, =card_number_to_id
    add	r0, r5, r4
    add	r0, r8
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_GROUND_COLLAPSE
    cmp	r1, r0
    beq	.L_skip_18
    ldr	r0, =CARD_OJAMA_KING
    cmp	r1, r0
    bne	.L_skip_19
.L_skip_18:
    add	r6, r3, #0
    add	r2, r7, #0
.L_skip_19:
    ldr	r0, [sp, #16]
    sub	r0, #1
    cmp	r0, #7
    bhi	.L_case_3
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_2
    .word .L_case
    .word .L_case
    .word .L_case
.L_case:
    movs	r3, #1
    str	r3, [sp, #8]
    b	.L_skip_20
.L_case_2:
    movs	r7, #1
    str	r7, [sp, #4]
.L_case_3:
    ldr	r0, [sp, #8]
    cmp	r0, #0
    bne	.L_skip_20
    ldr	r1, [sp, #4]
    cmp	r1, #0
    beq	.L_skip_17
.L_skip_20:
    movs	r0, #127
    and	r0, r2
    cmp	r0, #10
    bhi	.L_skip_17
    lsl	r0, r6, #8
    orr	r0, r2
    bl	F_08008ED8
    lsl	r0, r0, #16
    ldr	r3, =field_positions_6
    lsl	r2, r0, #8
    lsr	r2, r2, #21
    lsr	r0, r0, #24
    sub	r0, #1
    lsl	r1, r0, #3
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r2, r2, r1
    add	r1, r2, r3
    ldrh	r4, [r1, #0]
    add	r3, #4
    add	r2, r2, r3
    ldrh	r6, [r2, #0]
    lsl	r0, r0, #1
    movs	r1, #198
    sub	r1, r1, r0
    lsl	r1, r1, #16
    lsr	r5, r1, #16
    ldr	r2, [sp, #16]
    cmp	r2, #3
    bne	.L_skip_21
    add	r0, r5, #0
    add	r0, #64
    lsl	r0, r0, #16
    lsr	r5, r0, #16
.L_skip_21:
    lsl	r0, r6, #16
    orr	r4, r0
    movs	r3, #128
    lsl	r3, r3, #3
    add	r0, r3, #0
    orr	r5, r0
    lsl	r2, r5, #16
    lsr	r2, r2, #16
    add	r0, r4, #0
    movs	r1, #64
    bl	F_080E2DF4
.L_skip_17:
    ldr	r7, [sp, #0]
    add	r7, #1
    str	r7, [sp, #0]
    cmp	r7, r9
    bge	.L_skip_15
    b	.L_skip_14
.L_skip_15:
    ldr	r3, =field_positions_6
    ldr	r0, =DuelFieldState
    add	r1, r0, #0
    add	r1, #40
    add	r0, #41
    ldrb	r2, [r0, #0]
    sub	r2, #1
    lsl	r0, r2, #3
    add	r0, r0, r2
    ldrb	r1, [r1, #0]
    add	r0, r1, r0
    lsl	r0, r0, #3
    add	r1, r0, r3
    ldrh	r4, [r1, #0]
    add	r3, #4
    add	r0, r0, r3
    ldrh	r6, [r0, #0]
    lsl	r2, r2, #1
    movs	r0, #198
    sub	r0, r0, r2
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    ldr	r0, [sp, #8]
    cmp	r0, #0
    beq	.L_skip_22
    lsl	r0, r6, #16
    orr	r0, r4
    movs	r2, #128
    lsl	r2, r2, #3
    add	r1, r2, #0
    add	r2, r5, #0
    orr	r2, r1
    movs	r1, #64
    bl	F_080E2DF4
.L_skip_22:
    ldr	r3, [sp, #4]
    cmp	r3, #0
    bne	.L_skip_23
    b	.L_skip_4
.L_skip_23:
    add	r0, r5, #0
    add	r0, #64
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    lsl	r0, r6, #16
    orr	r4, r0
    movs	r7, #128
    lsl	r7, r7, #3
    add	r0, r7, #0
    orr	r5, r0
    lsl	r2, r5, #16
    lsr	r2, r2, #16
    add	r0, r4, #0
    movs	r1, #64
    bl	F_080E2DF4
    b	.L_skip_4
    .ltorg
.L_skip_3:
    ldr	r6, =PlayerDuelData
    movs	r2, #127
    mov	r0, sl
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r4, #128
    mov	r0, sl
    and	r0, r4
    asr	r0, r0, #7
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r5
    add	r1, r1, r0
    add	r3, r1, r6
    add	r0, r3, #0
    add	r0, #61
    ldrb	r0, [r0, #0]
    mov	r9, r0
    cmp	r0, #0
    bne	.L_skip_24
    b	.L_skip_4
.L_skip_24:
    add	r0, r3, #0
    add	r0, #60
    ldrb	r1, [r0, #0]
    add	r0, r1, #0
    and	r0, r2
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    and	r1, r4
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    add	r0, r1, #0
    mul	r0, r5
    add	r2, r2, r0
    add	r2, r2, r6
    ldrh	r1, [r2, #50]
    lsl	r0, r1, #20
    lsr	r7, r0, #24
    ldr	r0, [r2, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    mov	r8, r0
    movs	r2, #1
    str	r2, [sp, #20]
    ldr	r1, =card_number_to_id
    ldrh	r2, [r3, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldr	r1, =CARD_GROUND_COLLAPSE
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_25
    add	r0, r3, #0
    add	r0, #62
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    str	r0, [sp, #20]
    mov	r0, sl
    movs	r1, #31
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_25
    movs	r3, #0
    str	r3, [sp, #20]
.L_skip_25:
    mov	r0, r9
    sub	r0, #1
    cmp	r0, #7
    bhi	.L_case_6
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable_2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable_2:
    .word .L_case_4
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_5
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
.L_case_4:
    movs	r0, #1
    str	r0, [sp, #8]
    b	.L_case_6
.L_case_5:
    movs	r1, #1
    str	r1, [sp, #4]
.L_case_6:
    ldr	r2, [sp, #4]
    cmp	r2, #0
    bne	.L_skip_26
    ldr	r3, [sp, #8]
    cmp	r3, #0
    bne	.L_skip_26
    b	.L_skip_4
.L_skip_26:
    movs	r0, #0
    str	r0, [sp, #0]
    ldr	r1, [sp, #20]
    cmp	r0, r1
    bge	.L_skip_27
    movs	r2, #127
    mov	r9, r2
.L_loop_5:
    mov	r1, sl
    mov	r3, r9
    and	r1, r3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r3, r0, #4
    mov	r0, sl
    movs	r1, #128
    and	r0, r1
    asr	r0, r0, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    add	r2, r0, #0
    mul	r2, r1
    add	r0, r3, r2
    ldr	r1, =PlayerDuelData
    add	r0, r0, r1
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldr	r1, =CARD_GROUND_COLLAPSE
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_28
    ldr	r7, [sp, #0]
    lsl	r0, r7, #1
    add	r0, r0, r3
    add	r0, r0, r2
    ldr	r1, =UnkRam_02022290
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    mov	r7, r9
    and	r7, r1
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    mov	r8, r0
.L_skip_28:
    mov	r0, r8
    mov	r2, r9
    and	r0, r2
    cmp	r0, #10
    bhi	.L_skip_29
    lsl	r0, r7, #8
    mov	r3, r8
    orr	r0, r3
    bl	F_08008ED8
    lsl	r0, r0, #16
    lsl	r2, r0, #8
    lsr	r2, r2, #21
    lsr	r0, r0, #24
    sub	r0, #1
    lsl	r1, r0, #3
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r2, r2, r1
    ldr	r3, =field_positions_6
    add	r1, r2, r3
    ldrh	r4, [r1, #0]
    ldr	r1, =field_positions_6 + 4
    add	r2, r2, r1
    ldrh	r6, [r2, #0]
    lsl	r0, r0, #1
    movs	r1, #198
    sub	r1, r1, r0
    lsl	r1, r1, #16
    lsr	r5, r1, #16
    ldr	r2, [sp, #4]
    cmp	r2, #0
    beq	.L_skip_30
    add	r0, r5, #0
    add	r0, #64
    lsl	r0, r0, #16
    lsr	r5, r0, #16
.L_skip_30:
    lsl	r0, r6, #16
    orr	r4, r0
    movs	r3, #128
    lsl	r3, r3, #3
    add	r0, r3, #0
    orr	r5, r0
    lsl	r2, r5, #16
    lsr	r2, r2, #16
    add	r0, r4, #0
    movs	r1, #64
    bl	F_080E2DF4
.L_skip_29:
    ldr	r0, [sp, #0]
    add	r0, #1
    str	r0, [sp, #0]
    ldr	r1, [sp, #20]
    cmp	r0, r1
    blt	.L_loop_5
.L_skip_27:
    ldr	r3, =field_positions_6
    ldr	r0, =DuelFieldState
    add	r1, r0, #0
    add	r1, #40
    add	r0, #41
    ldrb	r2, [r0, #0]
    sub	r2, #1
    lsl	r0, r2, #3
    add	r0, r0, r2
    ldrb	r1, [r1, #0]
    add	r0, r1, r0
    lsl	r0, r0, #3
    add	r1, r0, r3
    ldrh	r4, [r1, #0]
    add	r3, #4
    add	r0, r0, r3
    ldrh	r6, [r0, #0]
    lsl	r2, r2, #1
    movs	r0, #198
    sub	r0, r0, r2
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    ldr	r2, [sp, #4]
    cmp	r2, #0
    beq	.L_skip_31
    add	r0, r5, #0
    add	r0, #64
    lsl	r0, r0, #16
    lsr	r5, r0, #16
.L_skip_31:
    lsl	r0, r6, #16
    orr	r4, r0
    movs	r3, #128
    lsl	r3, r3, #3
    add	r0, r3, #0
    orr	r5, r0
    lsl	r2, r5, #16
    lsr	r2, r2, #16
    add	r0, r4, #0
    movs	r1, #64
    bl	F_080E2DF4
.L_skip_4:
    add	sp, #28
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
