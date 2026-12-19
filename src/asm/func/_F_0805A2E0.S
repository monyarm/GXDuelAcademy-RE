.file "_F_0805A2E0.S"
.thumb
F_0805A2E0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #160
    str	r0, [sp, #136]
    str	r3, [sp, #144]
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    str	r1, [sp, #140]
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    mov	r8, r2
    movs	r0, #0
    mov	r9, r0
    movs	r1, #0
    str	r1, [sp, #148]
    ldr	r0, =PlayerDuelData
    movs	r1, #11
    ldr	r2, [sp, #136]
    mul	r1, r2
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r0, r0, r2
    add	r6, r1, r0
    movs	r5, #4
.L_loop:
    ldrb	r4, [r6, #0]
    cmp	r4, #255
    beq	.L_skip
    ldr	r0, [sp, #140]
    cmp	r4, r0
    beq	.L_skip
    cmp	r4, r8
    beq	.L_skip
    add	r0, r4, #0
    bl	F_08059F90
    cmp	r0, #0
    ble	.L_skip
    mov	r0, sp
    add	r0, r9
    add	r0, #8
    strb	r4, [r0, #0]
    movs	r1, #1
    add	r9, r1
.L_skip:
    add	r6, #1
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop
    movs	r5, #0
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop_2:
    ldr	r2, [sp, #136]
    add	r0, r2, #0
    mul	r0, r3
    add	r0, r5, r0
    ldr	r2, =0x00002824
    add	r1, r4, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_3
    ldr	r0, [sp, #140]
    cmp	r4, r0
    beq	.L_skip_3
    cmp	r4, r8
    beq	.L_skip_3
    add	r0, r4, #0
    bl	F_08059F90
    cmp	r0, #0
    ble	.L_skip_3
    mov	r0, sp
    add	r0, r9
    add	r0, #8
    strb	r4, [r0, #0]
    movs	r1, #1
    add	r9, r1
.L_skip_3:
    add	r5, #1
.L_skip_2:
    ldr	r4, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    ldr	r2, [sp, #136]
    add	r0, r2, #0
    mul	r0, r3
    add	r0, r0, r4
    ldrb	r1, [r0, #27]
    lsr	r2, r1, #7
    movs	r1, #63
    ldrb	r0, [r0, #28]
    and	r1, r0
    lsl	r1, r1, #1
    orr	r1, r2
    cmp	r5, r1
    blt	.L_loop_2
    mov	r2, r9
    sub	r2, #1
.L_loop_4:
    movs	r1, #1
    movs	r5, #0
    cmp	r5, r2
    bge	.L_skip_4
.L_loop_3:
    mov	r6, sp
    add	r6, r6, r5
    add	r6, #8
    ldrb	r0, [r6, #0]
    str	r1, [sp, #152]
    str	r2, [sp, #156]
    bl	F_08059F90
    add	r4, r0, #0
    add	r7, r5, #1
    mov	r5, sp
    add	r5, r5, r7
    add	r5, #8
    ldrb	r0, [r5, #0]
    bl	F_08059F90
    ldr	r1, [sp, #152]
    ldr	r2, [sp, #156]
    cmp	r4, r0
    bge	.L_skip_5
    ldrb	r1, [r6, #0]
    ldrb	r0, [r5, #0]
    strb	r0, [r6, #0]
    strb	r1, [r5, #0]
    movs	r1, #0
.L_skip_5:
    add	r5, r7, #0
    cmp	r5, r2
    bge	.L_skip_4
    cmp	r1, #0
    bne	.L_loop_3
.L_skip_4:
    cmp	r1, #0
    beq	.L_loop_4
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    mov	r2, r8
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_CONTRACT_WITH_THE_ABYSS
    cmp	r1, r0
    beq	.L_skip_6
    add	r0, #126
    cmp	r1, r0
    bne	.L_skip_7
.L_skip_6:
    movs	r0, #1
    str	r0, [sp, #148]
.L_skip_7:
    movs	r1, #1
    mov	r8, r1
.L_loop_6:
    movs	r0, #0
    str	r0, [sp, #0]
    ldr	r2, [sp, #148]
    str	r2, [sp, #4]
    ldr	r0, [sp, #136]
    ldr	r1, [sp, #140]
    add	r2, sp, #8
    mov	r3, r8
    bl	F_0805A13C
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #4
    bls	.L_skip_8
    b	.L_skip_9
.L_skip_8:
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
    .word .L_case
    .word .L_case_4
.L_case:
    movs	r5, #0
    mov	r0, r8
    lsl	r2, r0, #24
    cmp	r5, r8
    bge	.L_skip_10
.L_loop_5:
    ldr	r1, [sp, #144]
    add	r0, r1, r5
    mov	r1, sp
    add	r1, r1, r5
    add	r1, #8
    ldrb	r1, [r1, #0]
    strb	r1, [r0, #0]
    add	r5, #1
    cmp	r5, r8
    blt	.L_loop_5
.L_skip_10:
    lsr	r0, r2, #16
    b	.L_skip_11
.L_case_2:
    cmp	r8, r9
    bge	.L_skip_12
    movs	r2, #1
    add	r8, r2
    b	.L_loop_6
.L_skip_12:
    movs	r0, #1
    b	.L_skip_11
.L_case_3:
    mov	r0, r9
    cmp	r0, #1
    ble	.L_skip_13
    mov	r2, r9
    sub	r2, #1
.L_loop_8:
    movs	r1, #1
    movs	r5, #0
    cmp	r5, r2
    bge	.L_skip_14
.L_loop_7:
    mov	r6, sp
    add	r6, r6, r5
    add	r6, #8
    ldrb	r0, [r6, #0]
    str	r1, [sp, #152]
    str	r2, [sp, #156]
    bl	F_08059F90
    add	r4, r0, #0
    add	r7, r5, #1
    mov	r5, sp
    add	r5, r5, r7
    add	r5, #8
    ldrb	r0, [r5, #0]
    bl	F_08059F90
    ldr	r1, [sp, #152]
    ldr	r2, [sp, #156]
    cmp	r4, r0
    bge	.L_skip_15
    ldrb	r1, [r6, #0]
    ldrb	r0, [r5, #0]
    strb	r0, [r6, #0]
    strb	r1, [r5, #0]
    movs	r1, #0
.L_skip_15:
    add	r5, r7, #0
    cmp	r5, r2
    bge	.L_skip_14
    cmp	r1, #0
    bne	.L_loop_7
.L_skip_14:
    cmp	r1, #0
    beq	.L_loop_8
    movs	r5, #0
    add	r3, r2, #0
    cmp	r5, r2
    bge	.L_skip_16
    add	r1, sp, #8
.L_loop_9:
    ldrb	r0, [r1, #1]
    strb	r0, [r1, #0]
    add	r1, #1
    add	r5, #1
    cmp	r5, r3
    blt	.L_loop_9
.L_skip_16:
    mov	r9, r2
    b	.L_skip_7
.L_skip_13:
    movs	r0, #2
    b	.L_skip_11
.L_case_4:
    movs	r7, #0
    movs	r5, #0
    cmp	r7, r8
    bge	.L_skip_17
.L_loop_11:
    mov	r3, sp
    add	r3, r3, r5
    add	r3, #8
    ldrb	r2, [r3, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    ldr	r0, =PlayerDuelData
    add	r1, r1, r0
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    movs	r1, #127
    and	r1, r0
    add	r5, #1
    cmp	r1, #0
    beq	.L_skip_18
    add	r4, r5, #0
    cmp	r5, r9
    bge	.L_skip_18
    cmp	r7, #0
    bne	.L_skip_18
    ldr	r1, =PlayerDuelData
    mov	sl, r1
    movs	r2, #127
    mov	ip, r2
    add	r6, r3, #0
    add	r3, r5, #0
    add	r3, sp
    add	r3, #8
.L_loop_10:
    ldrb	r2, [r3, #0]
    mov	r0, ip
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, sl
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    mov	r0, ip
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_19
    ldrb	r1, [r3, #0]
    ldrb	r0, [r6, #0]
    strb	r0, [r3, #0]
    strb	r1, [r6, #0]
    movs	r7, #1
.L_skip_19:
    add	r3, #1
    add	r4, #1
    cmp	r4, r9
    bge	.L_skip_18
    cmp	r7, #0
    beq	.L_loop_10
.L_skip_18:
    cmp	r5, r8
    bge	.L_skip_17
    cmp	r7, #0
    beq	.L_loop_11
.L_skip_17:
    cmp	r7, #0
    beq	.L_skip_20
    movs	r0, #1
    mov	r8, r0
    b	.L_loop_6
    .ltorg
.L_skip_20:
    movs	r0, #4
    b	.L_skip_11
.L_skip_9:
    movs	r0, #5
.L_skip_11:
    add	sp, #160
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
