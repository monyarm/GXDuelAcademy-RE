.file "_F_0807A564.S"
.thumb
F_0807A564:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #28
    ldr	r1, =deck_char_table
    lsl	r0, r0, #3
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    ldr	r1, [r0, #8]
    str	r1, [sp, #8]
    ldr	r2, [r0, #16]
    str	r2, [sp, #12]
    ldr	r5, [r0, #12]
    str	r5, [sp, #16]
    ldr	r0, [r0, #20]
    str	r0, [sp, #20]
    mov	r1, sp
    movs	r2, #0
    add	r0, sp, #4
.L_loop:
    str	r2, [r0, #0]
    sub	r0, #4
    cmp	r0, r1
    bge	.L_loop
    movs	r6, #0
    str	r6, [sp, #24]
    ldr	r0, [sp, #16]
    cmp	r6, r0
    blt	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r1, [sp, #24]
    lsl	r5, r1, #3
    ldr	r2, [sp, #8]
    add	r0, r5, r2
    ldrb	r0, [r0, #2]
    lsl	r0, r0, #31
    lsr	r1, r0, #31
    lsl	r7, r1, #7
    add	r0, r1, #0
    lsl	r0, r0, #2
    add	r0, sp
    ldr	r0, [r0, #0]
    movs	r3, #127
    and	r0, r3
    orr	r7, r0
    ldr	r4, =PlayerDuelData
    add	r0, r7, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r7, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    mov	r8, r5
    cmp	r3, #11
    beq	.L_skip_3
    cmp	r3, #12
    bne	.L_skip_4
    add	r0, r7, #0
    bl	F_0800FFA8
    b	.L_skip_4
    .ltorg
.L_skip_3:
    add	r0, r7, #0
    bl	F_0800FF40
.L_skip_4:
    ldr	r0, [sp, #8]
    add	r0, r8
    ldrh	r0, [r0, #2]
    lsl	r0, r0, #23
    lsr	r0, r0, #24
    movs	r1, #127
    and	r1, r0
    cmp	r1, #15
    bls	.L_skip_5
    b	.L_case_2
.L_skip_5:
    lsl	r0, r1, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
.L_case:
    ldr	r5, =PlayerDuelData
    mov	r9, r5
    movs	r4, #127
    add	r0, r7, #0
    and	r0, r4
    lsl	r3, r0, #2
    add	r3, r3, r0
    lsl	r3, r3, #4
    lsr	r1, r7, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r3, r3, r0
    add	r3, r9
    ldr	r5, [sp, #8]
    add	r5, r8
    ldrh	r6, [r5, #2]
    lsl	r2, r6, #23
    lsr	r2, r2, #24
    lsl	r2, r2, #12
    ldr	r0, [r3, #48]
    ldr	r1, =0xFFF00FFF
    and	r0, r1
    orr	r0, r2
    str	r0, [r3, #48]
    ldrb	r0, [r5, #3]
    lsr	r1, r0, #1
    lsl	r1, r1, #4
    ldr	r0, =0xFFFFF00F
    ldrh	r2, [r3, #50]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #50]
    ldrb	r6, [r5, #4]
    lsl	r1, r6, #31
    movs	r0, #51
    add	r0, r0, r3
    mov	ip, r0
    lsr	r1, r1, #31
    lsl	r1, r1, #4
    movs	r0, #17
    neg	r0, r0
    mov	r2, ip
    ldrb	r2, [r2, #0]
    and	r0, r2
    orr	r0, r1
    mov	r6, ip
    strb	r0, [r6, #0]
    ldrb	r5, [r5, #4]
    lsl	r2, r5, #30
    lsr	r2, r2, #31
    lsl	r2, r2, #5
    movs	r1, #33
    neg	r1, r1
    and	r0, r1
    orr	r0, r2
    strb	r0, [r6, #0]
    ldr	r1, [r3, #48]
    lsl	r1, r1, #12
    lsr	r0, r1, #24
    and	r4, r0
    ldrh	r3, [r3, #50]
    lsl	r0, r3, #20
    lsr	r0, r0, #24
    add	r4, r4, r0
    lsr	r1, r1, #31
    movs	r0, #11
    mul	r0, r1
    add	r4, r4, r0
    ldr	r6, =TargetSelect - PlayerDuelData
    add	r6, r9
    add	r4, r4, r6
    strb	r7, [r4, #0]
    b	.L_case_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    add	r0, r7, #0
    bl	F_08011468
    b	.L_case_2
.L_case_6:
    add	r0, r7, #0
    bl	F_0801045C
    b	.L_case_2
.L_case_7:
    ldr	r0, =PlayerDuelData
    mov	sl, r0
    add	r0, r7, #0
    movs	r1, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r0, r7, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	r9, r2
    mov	r5, r9
    mul	r5, r0
    add	r0, r5, #0
    add	r1, r1, r0
    mov	r6, sl
    add	r4, r1, r6
    ldr	r3, [sp, #8]
    add	r3, r8
    ldrh	r0, [r3, #2]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    lsl	r2, r2, #12
    ldr	r0, [r4, #48]
    ldr	r1, =0xFFF00FFF
    and	r0, r1
    orr	r0, r2
    str	r0, [r4, #48]
    ldrb	r3, [r3, #3]
    lsr	r0, r3, #1
    lsl	r0, r0, #4
    ldr	r2, =0xFFFFF00F
    ldrh	r1, [r4, #50]
    and	r2, r1
    orr	r2, r0
    strh	r2, [r4, #50]
    ldr	r0, [r4, #48]
    lsl	r5, r0, #12
    movs	r6, #128
    lsr	r0, r5, #31
    mov	r1, r9
    mul	r1, r0
    add	r0, r1, #0
    add	r0, sl
    ldrb	r1, [r0, #27]
    lsr	r3, r1, #7
    movs	r1, #63
    mov	ip, r1
    ldrb	r0, [r0, #28]
    and	r1, r0
    lsl	r1, r1, #1
    orr	r1, r3
    lsl	r2, r2, #20
    lsr	r0, r2, #24
    add	r0, #1
    cmp	r1, r0
    bge	.L_skip_6
    lsr	r1, r5, #24
    add	r0, r6, #0
    and	r0, r1
    lsr	r0, r0, #7
    mov	r3, r9
    mul	r3, r0
    add	r3, sl
    lsr	r2, r2, #24
    add	r2, #1
    lsl	r2, r2, #16
    lsr	r1, r2, #16
    movs	r0, #1
    and	r1, r0
    lsl	r1, r1, #7
    movs	r0, #127
    ldrb	r5, [r3, #27]
    and	r0, r5
    orr	r0, r1
    strb	r0, [r3, #27]
    lsr	r2, r2, #17
    mov	r0, ip
    and	r2, r0
    movs	r0, #64
    neg	r0, r0
    ldrb	r1, [r3, #28]
    and	r0, r1
    orr	r0, r2
    strb	r0, [r3, #28]
.L_skip_6:
    ldrh	r2, [r4, #50]
    lsl	r0, r2, #20
    lsr	r0, r0, #24
    movs	r1, #127
    and	r1, r0
    ldr	r0, [r4, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r6, r0
    lsr	r0, r6, #7
    mov	r5, r9
    mul	r5, r0
    add	r0, r5, #0
    add	r1, r1, r0
    ldr	r0, =UnkRam_02024A74 - PlayerDuelData
    add	r0, sl
    add	r1, r1, r0
    strb	r7, [r1, #0]
    b	.L_case_2
    .ltorg
.L_case_4:
    ldr	r2, [sp, #8]
    add	r2, r8
    ldrh	r6, [r2, #2]
    lsl	r1, r6, #23
    lsr	r1, r1, #24
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldrb	r2, [r2, #3]
    lsr	r1, r2, #1
    add	r2, r7, #0
    bl	F_0800FBDC
    b	.L_case_2
.L_case_3:
    ldr	r2, [sp, #8]
    add	r2, r8
    ldrh	r0, [r2, #2]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldrb	r2, [r2, #3]
    lsr	r1, r2, #1
    add	r2, r7, #0
    bl	F_0800FA38
.L_case_2:
    ldr	r0, [sp, #8]
    add	r0, r8
    ldrb	r0, [r0, #2]
    lsl	r0, r0, #31
    lsr	r1, r0, #31
    lsl	r1, r1, #2
    add	r1, sp
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    add	r0, sp
    ldr	r0, [r0, #0]
    add	r0, #1
    str	r0, [r1, #0]
    ldr	r1, [sp, #24]
    add	r1, #1
    str	r1, [sp, #24]
    ldr	r2, [sp, #16]
    cmp	r1, r2
    bge	.L_skip_2
    b	.L_skip
.L_skip_2:
    ldr	r5, [sp, #20]
    cmp	r5, #0
    ble	.L_skip_7
    ldr	r4, [sp, #12]
    str	r5, [sp, #24]
.L_loop_2:
    ldrh	r0, [r4, #0]
    ldrh	r1, [r4, #2]
    ldrh	r2, [r4, #4]
    ldrh	r3, [r4, #6]
    bl	DrawDialogueText
    add	r4, #8
    ldr	r6, [sp, #24]
    sub	r6, #1
    str	r6, [sp, #24]
    cmp	r6, #0
    bne	.L_loop_2
.L_skip_7:
    add	sp, #28
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
