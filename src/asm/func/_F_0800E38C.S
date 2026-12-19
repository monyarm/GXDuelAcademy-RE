.file "_F_0800E38C.S"
.thumb
F_0800E38C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    lsl	r0, r0, #24
    lsr	r4, r0, #24
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #24
    lsr	r7, r0, #31
    movs	r3, #127
    mov	ip, r4
    mov	r0, ip
    and	r0, r3
    mov	ip, r0
    mov	r5, ip
    ldr	r2, =PlayerDuelData
    mov	r8, r2
    lsl	r0, r5, #2
    add	r0, r0, r5
    lsl	r0, r0, #4
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r2, r7
    add	r0, r0, r2
    mov	r6, r8
    add	r2, r0, r6
    ldr	r0, [r2, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    movs	r0, #128
    lsl	r0, r0, #8
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #31
    mov	r9, r0
    movs	r0, #248
    lsl	r0, r0, #7
    and	r0, r1
    lsr	r6, r0, #10
    movs	r0, #252
    lsl	r0, r0, #2
    and	r0, r1
    lsr	r0, r0, #4
    mov	sl, r0
    movs	r0, #8
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #19
    str	r0, [sp, #0]
    movs	r0, #4
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #18
    str	r0, [sp, #4]
    cmp	r3, #0
    beq	.L_skip
    add	r1, r2, #0
    add	r1, #59
    movs	r0, #0
    strb	r0, [r1, #0]
.L_skip:
    cmp	r6, #0
    beq	.L_skip_2
    add	r1, r2, #0
    add	r1, #59
    movs	r0, #0
    strb	r0, [r1, #0]
.L_skip_2:
    mov	r0, ip
    sub	r0, #100
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #26
    bhi	.L_skip_3
    cmp	r6, #5
    beq	.L_skip_3
    cmp	r6, #5
    bgt	.L_skip_4
    cmp	r6, #0
    beq	.L_skip_3
    b	.L_skip_5
    .ltorg
.L_skip_4:
    cmp	r6, #10
    beq	.L_skip_3
    cmp	r6, #17
    beq	.L_skip_6
.L_skip_5:
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r8
    ldr	r0, [r1, #48]
    movs	r2, #255
    lsl	r2, r2, #12
    orr	r0, r2
    str	r0, [r1, #48]
    ldr	r0, =0xFFFF8000
    ldrh	r2, [r1, #36]
    and	r0, r2
    strh	r0, [r1, #36]
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    cmp	r6, #17
    bls	.L_skip_6
    b	.L_case_2
.L_skip_6:
    lsl	r0, r6, #2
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
    .word .L_case_2
    .word .L_case_8
.L_case_8:
    lsl	r1, r5, #2
    add	r1, r1, r5
    lsl	r1, r1, #4
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r8
    mov	r6, r9
    lsl	r3, r6, #7
    movs	r0, #17
    orr	r3, r0
    lsl	r3, r3, #12
    ldr	r0, [r1, #48]
    ldr	r2, =0xFFF00FFF
    and	r0, r2
    orr	r0, r3
    str	r0, [r1, #48]
    b	.L_case_2
    .ltorg
.L_case:
    .hword 0x00A9
    add	r1, r1, r5
    lsl	r1, r1, #4
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r8
    mov	r0, r9
    lsl	r2, r0, #7
    orr	r2, r6
    lsl	r2, r2, #12
    ldr	r0, [r1, #48]
    ldr	r3, =0xFFF00FFF
    and	r0, r3
    orr	r0, r2
    str	r0, [r1, #48]
    mov	r3, sl
    lsl	r2, r3, #4
    ldr	r0, =0xFFFFF00F
    ldrh	r3, [r1, #50]
    and	r0, r3
    orr	r0, r2
    strh	r0, [r1, #50]
    add	r1, #51
    ldr	r0, [sp, #0]
    lsl	r2, r0, #4
    movs	r0, #17
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    orr	r0, r2
    ldr	r2, [sp, #4]
    lsl	r3, r2, #5
    movs	r2, #33
    neg	r2, r2
    and	r0, r2
    orr	r0, r3
    strb	r0, [r1, #0]
    mov	r3, sl
    add	r0, r6, r3
    movs	r1, #11
    mov	r6, r9
    mul	r6, r1
    add	r1, r6, #0
    add	r0, r0, r1
    ldr	r1, =TargetSelect - PlayerDuelData
    add	r1, r8
    add	r0, r0, r1
    strb	r4, [r0, #0]
    b	.L_skip_8
    .ltorg
.L_case_7:
    lsl	r1, r5, #2
    add	r1, r1, r5
    lsl	r1, r1, #4
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r8
    add	r3, r1, #0
    add	r3, #51
    movs	r0, #63
    ldrb	r2, [r3, #0]
    and	r0, r2
    strb	r0, [r3, #0]
    add	r1, #52
    movs	r0, #4
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    mov	r0, r9
    add	r1, r4, #0
    bl	F_080117A0
    b	.L_skip_8
    .ltorg
.L_case_4:
    lsl	r1, r5, #2
    add	r1, r1, r5
    lsl	r1, r1, #4
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r8
    add	r3, r1, #0
    add	r3, #51
    movs	r0, #63
    ldrb	r6, [r3, #0]
    and	r0, r6
    strb	r0, [r3, #0]
    add	r1, #52
    movs	r0, #4
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    mov	r0, r9
    mov	r1, sl
    add	r2, r4, #0
    bl	F_0800FBDC
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    lsl	r1, r5, #2
    add	r1, r1, r5
    lsl	r1, r1, #4
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r8
    add	r3, r1, #0
    add	r3, #51
    movs	r0, #63
    ldrb	r6, [r3, #0]
    and	r0, r6
    strb	r0, [r3, #0]
    add	r1, #52
    movs	r0, #4
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    mov	r0, r9
    mov	r1, sl
    add	r2, r4, #0
    bl	F_0800FA38
.L_skip_8:
    add	r0, r4, #0
    movs	r1, #4
    bl	F_0800E194
    b	.L_case_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    lsl	r1, r5, #2
    add	r1, r1, r5
    lsl	r1, r1, #4
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r8
    add	r3, r1, #0
    add	r3, #51
    movs	r0, #63
    ldrb	r6, [r3, #0]
    and	r0, r6
    strb	r0, [r3, #0]
    add	r1, #52
    movs	r0, #4
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    add	r0, r4, #0
    bl	F_08011468
    b	.L_case_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_6:
    lsl	r1, r5, #2
    add	r1, r1, r5
    lsl	r1, r1, #4
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r8
    add	r3, r1, #0
    add	r3, #51
    movs	r0, #63
    ldrb	r6, [r3, #0]
    and	r0, r6
    strb	r0, [r3, #0]
    add	r1, #52
    movs	r0, #4
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    add	r0, r4, #0
    bl	F_0801045C
.L_case_2:
    add	r0, r4, #0
    bl	F_0800E2E4
.L_skip_7:
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
