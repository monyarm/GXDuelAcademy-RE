.file "_F_0803123C.S"
.thumb
F_0803123C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    sub	sp, #24
    mov	r8, r0
    add	r5, r1, #0
    mov	r9, r2
    mov	r1, sp
    mov	r0, r9
    ldmia	r0!, {r2, r3, r4}
    stmia	r1!, {r2, r3, r4}
    ldmia	r0!, {r2, r3, r4}
    stmia	r1!, {r2, r3, r4}
    ldr	r4, =PlayerDuelData
    movs	r3, #127
    add	r0, r5, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r2, r1, r4
    ldr	r0, [r2, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    add	r7, r4, #0
    cmp	r3, #5
    beq	.L_skip
    cmp	r3, #5
    bgt	.L_skip_2
    cmp	r3, #0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r3, #10
    beq	.L_skip
    cmp	r3, #15
    beq	.L_skip_5
    b	.L_skip_4
.L_skip_5:
    ldr	r3, =card_stats
    ldrh	r2, [r2, #36]
    lsl	r2, r2, #17
    lsr	r0, r2, #15
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #21
    beq	.L_skip_6
    cmp	r0, #22
    bne	.L_skip_7
    ldr	r1, =0x0000562E
    add	r0, r7, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    cmp	r0, r8
    beq	.L_skip_8
    b	.L_skip_4
.L_skip_8:
    lsr	r0, r2, #15
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    movs	r1, #224
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #17
    cmp	r0, #5
    bne	.L_skip_6
    b	.L_skip_4
.L_skip_6:
    movs	r0, #0
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r0, =card_number_to_id
    lsr	r1, r2, #16
    add	r1, r1, r0
    movs	r0, #254
    lsl	r0, r0, #4
    ldrh	r1, [r1, #0]
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r1, =card_number_to_id
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_INJECTION_FAIRY_LILY
    cmp	r1, r0
    bne	.L_skip_11
    b	.L_skip_4
.L_skip_11:
    cmp	r1, r0
    bgt	.L_skip_12
    ldr	r0, =0x00001147
    b	.L_skip_10
    .ltorg
.L_skip_12:
    ldr	r0, =0x00001906
.L_skip_10:
    cmp	r1, r0
    beq	.L_skip_4
    b	.L_skip_6
    .ltorg
.L_skip:
    ldr	r3, =card_stats
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r6, r1, r7
    ldrh	r4, [r6, #36]
    lsl	r2, r4, #17
    lsr	r0, r2, #15
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #21
    beq	.L_skip_13
    cmp	r0, #22
    bne	.L_skip_6
    movs	r4, #1
    lsr	r0, r2, #17
    bl	F_08030330
    cmp	r0, #1
    bgt	.L_skip_14
    movs	r4, #0
.L_skip_14:
    mov	r1, r9
    ldr	r0, [r1, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #26
    cmp	r0, #0
    beq	.L_skip_15
    cmp	r0, #2
    bne	.L_skip_16
.L_skip_15:
    ldr	r2, =0x0000562E
    add	r1, r7, r2
    movs	r0, #28
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #4
    bne	.L_skip_16
    ldr	r1, =card_number_to_id
    ldrh	r6, [r6, #36]
    lsl	r0, r6, #17
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_SENRI_EYE
    cmp	r1, r0
    beq	.L_skip_17
    cmp	r1, r0
    bgt	.L_skip_18
    ldr	r0, =CARD_INSPECTION
    cmp	r1, r0
    beq	.L_skip_17
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_18:
    ldr	r0, =CARD_RECYCLE
    cmp	r1, r0
    bne	.L_skip_16
.L_skip_17:
    movs	r4, #1
.L_skip_16:
    cmp	r4, #0
    bne	.L_skip_13
    b	.L_skip_6
.L_skip_13:
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_4
    add	r0, r5, #0
    movs	r1, #32
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_4
    mov	r2, sp
    ldrb	r1, [r2, #1]
    movs	r0, #31
    neg	r0, r0
    and	r0, r1
    movs	r1, #12
    orr	r0, r1
    strb	r0, [r2, #1]
.L_skip_4:
    mov	r1, sp
    movs	r0, #1
    mov	r3, r8
    and	r3, r0
    movs	r0, #2
    neg	r0, r0
    ldrb	r4, [r1, #0]
    and	r0, r4
    orr	r0, r3
    strb	r0, [r1, #0]
    mov	r2, sp
    movs	r0, #255
    and	r5, r0
    lsl	r1, r5, #1
    ldr	r0, =0xFFFFFE01
    ldrh	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    mov	r0, sp
    movs	r1, #0
    bl	F_08030834
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_skip_9:
    add	sp, #24
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
