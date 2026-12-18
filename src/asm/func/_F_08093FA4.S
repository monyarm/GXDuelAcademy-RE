.file "_F_08093FA4.S"
.thumb
F_08093FA4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    movs	r2, #128
    add	r1, r3, #0
    and	r1, r2
    lsl	r1, r1, #24
    lsr	r7, r1, #31
    movs	r1, #127
    and	r3, r1
    lsr	r5, r0, #24
    movs	r0, #127
    and	r5, r0
    cmp	r3, #15
    bls	.L_skip
    b	.L_case_2
.L_skip:
    lsl	r0, r3, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_3
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
    .word .L_case_8
    .word .L_case_9
.L_case_9:
    movs	r0, #0
    mov	ip, r0
    lsl	r6, r7, #2
    orr	r6, r7
    ldr	r3, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r1, r7, #0
    mul	r1, r0
    add	r1, r1, r3
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    add	r1, r3, #0
    cmp	r0, #9
    bhi	.L_skip_2
    ldr	r0, =DuelFieldState
    add	r0, #42
    strb	r5, [r0, #0]
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r5, #9
    bhi	.L_skip_4
    ldr	r0, =DuelFieldState
    add	r1, r0, #0
    add	r1, #42
    strb	r5, [r1, #0]
    add	r0, #43
    add	r0, r7, r0
    mov	r1, ip
    strb	r1, [r0, #0]
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    cmp	r5, #10
    bls	.L_skip_5
    sub	r0, #10
    cmp	r5, r0
    bge	.L_skip_5
    ldr	r0, =DuelFieldState
    add	r1, r0, #0
    add	r1, #42
    mov	r2, ip
    strb	r2, [r1, #0]
    add	r0, #43
    add	r0, r7, r0
    strb	r5, [r0, #0]
    b	.L_skip_3
    .ltorg
.L_skip_5:
    ldr	r4, =DuelFieldState
    add	r3, r5, #0
    add	r3, #10
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r2, r7, #0
    mul	r2, r0
    add	r2, r2, r1
    ldrb	r5, [r2, #27]
    lsr	r5, r5, #7
    mov	r8, r5
    movs	r1, #63
    add	r0, r1, #0
    ldrb	r5, [r2, #28]
    and	r0, r5
    lsl	r0, r0, #1
    mov	r5, r8
    orr	r0, r5
    sub	r3, r3, r0
    add	r0, r4, #0
    add	r0, #42
    strb	r3, [r0, #0]
    add	r4, #43
    add	r4, r7, r4
    ldrb	r3, [r2, #27]
    lsr	r0, r3, #7
    ldrb	r2, [r2, #28]
    and	r1, r2
    lsl	r1, r1, #1
    orr	r1, r0
    sub	r1, #10
    strb	r1, [r4, #0]
    b	.L_skip_3
    .ltorg
.L_case_6:
    cmp	r7, #0
    bne	.L_skip_6
    movs	r5, #7
    b	.L_skip_7
.L_skip_6:
    movs	r0, #1
    b	.L_skip_8
.L_case_7:
    cmp	r7, #0
    bne	.L_skip_9
    movs	r1, #7
    mov	ip, r1
    movs	r6, #2
    b	.L_skip_3
.L_skip_9:
    movs	r2, #1
    mov	ip, r2
    b	.L_skip_10
.L_case_8:
    cmp	r7, #0
    bne	.L_skip_11
    movs	r3, #8
    mov	ip, r3
    movs	r6, #2
    b	.L_skip_3
.L_skip_11:
    movs	r5, #0
    mov	ip, r5
    b	.L_skip_10
.L_case_5:
    cmp	r7, #0
    bne	.L_skip_12
    movs	r0, #1
    mov	ip, r0
    movs	r6, #1
    b	.L_skip_3
.L_skip_12:
    movs	r1, #7
    mov	ip, r1
    movs	r6, #4
    b	.L_skip_3
.L_case_4:
    cmp	r7, #0
    bne	.L_skip_13
    movs	r2, #1
    mov	ip, r2
    movs	r6, #2
    b	.L_skip_3
.L_skip_13:
    movs	r3, #7
    mov	ip, r3
    b	.L_skip_10
.L_case_3:
    cmp	r7, #0
    bne	.L_skip_14
    add	r5, #2
.L_skip_7:
    mov	ip, r5
    movs	r6, #1
    b	.L_skip_3
.L_skip_14:
    movs	r0, #6
    sub	r0, r0, r5
    lsl	r0, r0, #24
    lsr	r0, r0, #24
.L_skip_8:
    mov	ip, r0
    movs	r6, #4
    b	.L_skip_3
.L_case:
    cmp	r7, #0
    bne	.L_skip_15
    add	r5, #2
    mov	ip, r5
    movs	r6, #2
    b	.L_skip_3
.L_skip_15:
    movs	r0, #6
    sub	r0, r0, r5
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    mov	ip, r0
.L_skip_10:
    movs	r6, #3
.L_skip_3:
    ldr	r1, =DuelFieldState
    add	r0, r1, #0
    add	r0, #40
    mov	r5, ip
    strb	r5, [r0, #0]
    add	r2, r1, #0
    add	r2, #41
    strb	r6, [r2, #0]
    movs	r0, #6
    ldrb	r1, [r1, #3]
    and	r0, r1
    cmp	r0, #4
    bne	.L_skip_16
    ldrb	r0, [r2, #0]
    bl	F_0807F454
    lsl	r0, r0, #24
    lsr	r1, r0, #24
    cmp	r1, #0
    beq	.L_skip_16
    ldr	r0, =UnkRam_02028240
    strb	r1, [r0, #6]
.L_skip_16:
    ldr	r2, =DuelFieldState
    movs	r0, #6
    ldrb	r1, [r2, #3]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_17
    ldr	r1, =UnkRam_02028234
    movs	r0, #3
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
.L_skip_17:
    ldr	r0, =0x0000FFFD
    ldrh	r5, [r2, #4]
    and	r0, r5
    strh	r0, [r2, #4]
.L_case_2:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
