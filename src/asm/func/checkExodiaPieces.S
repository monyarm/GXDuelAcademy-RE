.file "checkExodiaPieces.S"
.thumb
CheckExodiaPieces:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    mov	ip, r0
    movs	r4, #0
    movs	r5, #0
    ldr	r6, =PlayerDuelData
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    mov	r0, ip
    mul	r0, r7
    add	r0, r0, r6
    ldrb	r1, [r0, #27]
    lsr	r2, r1, #7
    movs	r1, #63
    ldrb	r0, [r0, #28]
    and	r1, r0
    lsl	r1, r1, #1
    orr	r1, r2
    mov	r8, r6
    cmp	r4, r1
    bge	.L_skip
.L_loop:
    ldr	r3, =card_number_to_id
    mov	r0, ip
    mul	r0, r7
    add	r0, r5, r0
    ldr	r2, =UnkRam_02024A74 - PlayerDuelData
    add	r1, r6, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r1, r6
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    ldr	r1, =0xFFFFF049
    add	r0, r0, r1
    cmp	r0, #4
    bhi	.L_skip_2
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
    b	.L_skip_3
.L_case_2:
    movs	r0, #2
    b	.L_skip_3
.L_case_3:
    movs	r0, #4
    b	.L_skip_3
.L_case_4:
    movs	r0, #8
    b	.L_skip_3
.L_case_5:
    movs	r0, #16
.L_skip_3:
    orr	r4, r0
.L_skip_2:
    add	r5, #1
    mov	r6, r8
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    mov	r0, ip
    mul	r0, r7
    add	r0, r0, r6
    ldrb	r1, [r0, #27]
    lsr	r2, r1, #7
    movs	r1, #63
    ldrb	r0, [r0, #28]
    and	r1, r0
    lsl	r1, r1, #1
    orr	r1, r2
    cmp	r5, r1
    blt	.L_loop
.L_skip:
    cmp	r4, #31
    beq	.L_skip_4
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r0, #1
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
