.file "_F_080185D4.S"
.thumb
F_080185D4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    bl	CleanupCardActions
    movs	r7, #0
.L_loop_4:
    movs	r0, #0
    mov	r8, r0
    add	r1, r7, #1
    str	r1, [sp, #0]
.L_loop_2:
    ldr	r2, =PlayerDuelData
    mov	r9, r2
    movs	r0, #11
    mul	r0, r7
    add	r0, r8
    ldr	r1, =TargetSelect - PlayerDuelData
    add	r1, r9
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    mov	ip, r9
    cmp	r4, #255
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    movs	r1, #127
    and	r1, r4
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bhi	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r4, #7
    ldr	r6, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r6
    add	r0, r0, r1
    add	r1, r0, r2
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_2
    ldr	r0, =card_number_to_id
    ldrh	r1, [r1, #36]
    lsl	r1, r1, #17
    lsr	r1, r1, #16
    add	r1, r1, r0
    ldr	r2, =CARD_EXODIA_NECROSS
    mov	sl, r0
    ldrh	r1, [r1, #0]
    cmp	r1, r2
    bne	.L_skip_2
    movs	r3, #0
    movs	r5, #0
    add	r0, r7, #0
    mul	r0, r6
    add	r0, ip
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r3, r0
    bge	.L_skip_4
.L_loop:
    add	r0, r7, #0
    mul	r0, r6
    add	r0, r5, r0
    ldr	r1, =UnkRam_02024B74 - PlayerDuelData
    add	r1, r9
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    cmp	r2, r4
    beq	.L_skip_5
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mul	r1, r6
    add	r0, r0, r1
    add	r0, r9
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldrh	r0, [r0, #0]
    ldr	r1, =0xFFFFF049
    add	r0, r0, r1
    cmp	r0, #4
    bhi	.L_skip_5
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
.L_case:
    movs	r0, #1
    b	.L_skip_6
.L_case_2:
    movs	r0, #2
    b	.L_skip_6
.L_case_3:
    movs	r0, #4
    b	.L_skip_6
.L_case_4:
    movs	r0, #8
    b	.L_skip_6
.L_case_5:
    movs	r0, #16
.L_skip_6:
    orr	r3, r0
.L_skip_5:
    add	r5, #1
    mov	r9, ip
    ldr	r6, =PLAYER_DUEL_DATA_SIZE
    add	r0, r7, #0
    mul	r0, r6
    add	r0, ip
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r5, r0
    blt	.L_loop
.L_skip_4:
    cmp	r3, #31
    beq	.L_skip_2
    movs	r0, #1
    add	r1, r7, #0
    and	r1, r0
    lsl	r1, r1, #15
    ldr	r2, =0x00004001
    add	r0, r2, #0
    orr	r1, r0
    add	r2, r4, #0
    add	r0, r2, #0
    bl	SendCardToGraveyard
.L_skip_2:
    movs	r0, #1
    add	r8, r0
    mov	r1, r8
    cmp	r1, #4
    bgt	.L_skip_7
    b	.L_loop_2
.L_skip_7:
    ldr	r4, =PlayerDuelData
    movs	r0, #11
    mul	r0, r7
    add	r0, r4, r0
    ldr	r2, =0x00005615
    add	r3, r0, r2
    movs	r0, #5
    mov	r8, r0
.L_loop_3:
    ldrb	r2, [r3, #0]
    cmp	r2, #255
    beq	.L_skip_8
    movs	r1, #127
    and	r1, r2
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_8
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r4
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
.L_skip_8:
    add	r3, #1
    movs	r1, #1
    neg	r1, r1
    add	r8, r1
    mov	r2, r8
    cmp	r2, #0
    bge	.L_loop_3
    ldr	r7, [sp, #0]
    cmp	r7, #1
    bgt	.L_skip_9
    b	.L_loop_4
.L_skip_9:
    bl	ProcessCardActions
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
