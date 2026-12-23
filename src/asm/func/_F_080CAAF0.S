.file "_F_080CAAF0.S"
.thumb
F_080CAAF0:
    push	{r4, r5, r6, lr}
    bl	F_080CA2F8
    ldr	r0, =StudentRankingScreen
    ldrb	r0, [r0, #0]
    cmp	r0, #4
    bls	.L_skip
    b	.L_skip_2
.L_skip:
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
    ldr	r1, =StudentRankingScreen
    ldrb	r0, [r1, #1]
    add	r4, r1, #0
    cmp	r0, #2
    beq	.L_skip_3
    cmp	r0, #2
    bgt	.L_skip_4
    cmp	r0, #1
    beq	.L_skip_5
    b	.L_skip_2
    .ltorg
.L_skip_4:
    cmp	r0, #4
    ble	.L_skip_6
    b	.L_skip_2
.L_skip_6:
    ldrb	r0, [r4, #2]
    add	r0, #1
    strb	r0, [r4, #2]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #7
    bhi	.L_skip_7
    b	.L_skip_2
.L_skip_7:
    movs	r0, #0
    strb	r0, [r4, #2]
    ldrb	r0, [r4, #1]
    strb	r0, [r4, #0]
    movs	r0, #2
    strb	r0, [r4, #1]
    b	.L_skip_2
.L_skip_5:
    ldrb	r0, [r4, #2]
    add	r0, #1
    strb	r0, [r4, #2]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #7
    bhi	.L_skip_8
    b	.L_skip_2
.L_skip_8:
    movs	r0, #0
    strb	r0, [r4, #2]
    ldrb	r0, [r4, #1]
    add	r0, #1
    strb	r0, [r4, #1]
    b	.L_skip_2
.L_skip_3:
    ldr	r2, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r2, r0
    movs	r0, #3
    ldrh	r1, [r1, #0]
    and	r0, r1
    add	r5, r2, #0
    cmp	r0, #0
    beq	.L_skip_9
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_9:
    movs	r6, #163
    lsl	r6, r6, #1
    add	r1, r5, r6
    movs	r0, #128
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_10
    add	r3, r4, #0
    add	r3, #128
    ldrh	r0, [r3, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #23
    add	r0, r4, #0
    add	r0, #130
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r0, r0, #24
    lsl	r0, r0, #3
    sub	r0, #120
    cmp	r1, r0
    bge	.L_skip_10
    ldr	r0, [r3, #0]
    ldr	r1, =0x0003FE00
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_10
    movs	r0, #1
    strb	r0, [r4, #0]
    ldrh	r2, [r3, #0]
    lsl	r1, r2, #23
    lsr	r1, r1, #23
    add	r1, #4
    add	r6, #185
    add	r0, r6, #0
    and	r1, r0
    ldr	r0, =0xFFFFFE00
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #0]
    ldr	r1, =REG_BG2VOFS
    lsl	r0, r0, #23
    lsr	r0, r0, #23
    strh	r0, [r1, #0]
    sub	r1, #4
    strh	r0, [r1, #0]
.L_skip_10:
    movs	r0, #163
    lsl	r0, r0, #1
    add	r1, r5, r0
    movs	r0, #64
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_11
    add	r3, r4, #0
    add	r3, #128
    ldr	r5, =0x000001FF
    add	r0, r5, #0
    ldrh	r1, [r3, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_11
    ldr	r0, [r3, #0]
    ldr	r1, =0x0003FE00
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_11
    movs	r0, #2
    strb	r0, [r4, #0]
    ldrh	r2, [r3, #0]
    lsl	r0, r2, #23
    lsr	r0, r0, #23
    sub	r0, #4
    and	r0, r5
    ldr	r1, =0xFFFFFE00
    and	r1, r2
    orr	r1, r0
    strh	r1, [r3, #0]
    ldr	r0, =REG_BG2VOFS
    lsl	r1, r1, #23
    lsr	r1, r1, #23
    strh	r1, [r0, #0]
    sub	r0, #4
    strh	r1, [r0, #0]
.L_skip_11:
    ldr	r1, =SysState
    movs	r5, #164
    lsl	r5, r5, #1
    add	r1, r1, r5
    movs	r0, #128
    lsl	r0, r0, #1
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_12
    add	r2, r4, #0
    add	r2, #128
    ldr	r0, [r2, #0]
    ldr	r1, =0x0003FE00
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_13
    ldrh	r2, [r2, #0]
    lsl	r0, r2, #23
    lsr	r0, r0, #26
    bl	DrawPuzzleWindow
.L_skip_13:
    add	r0, r4, #0
    add	r0, #132
    movs	r1, #1
    movs	r2, #0
    bl	ObjAnimeSetAnim
    movs	r0, #3
    strb	r0, [r4, #1]
    movs	r0, #0
    bl	PlaySfx
.L_skip_12:
    ldr	r1, =SysState
    movs	r6, #164
    lsl	r6, r6, #1
    add	r1, r1, r6
    movs	r0, #128
    lsl	r0, r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_14
    b	.L_skip_2
.L_skip_14:
    ldr	r4, =StudentRankingScreen
    add	r2, r4, #0
    add	r2, #128
    ldr	r0, [r2, #0]
    ldr	r1, =0x0003FE00
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_15
    ldrh	r2, [r2, #0]
    lsl	r0, r2, #23
    lsr	r0, r0, #26
    bl	DrawPuzzleWindow
.L_skip_15:
    add	r0, r4, #0
    add	r0, #132
    movs	r1, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    movs	r0, #4
    strb	r0, [r4, #1]
    movs	r0, #0
    bl	PlaySfx
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldr	r4, =StudentRankingScreen
    add	r3, r4, #0
    add	r3, #128
    ldrh	r2, [r3, #0]
    lsl	r0, r2, #23
    lsr	r0, r0, #23
    add	r0, #4
    ldr	r5, =0x000001FF
    add	r1, r5, #0
.L_loop:
    and	r0, r1
    ldr	r1, =0xFFFFFE00
    and	r1, r2
    orr	r1, r0
    strh	r1, [r3, #0]
    ldr	r0, =REG_BG2VOFS
    lsl	r1, r1, #23
    lsr	r2, r1, #23
    strh	r2, [r0, #0]
    sub	r0, #4
    strh	r2, [r0, #0]
    add	r1, r2, #0
    movs	r0, #7
    and	r1, r0
    cmp	r1, #0
    bne	.L_skip_2
    strb	r1, [r4, #0]
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    ldr	r4, =StudentRankingScreen
    add	r3, r4, #0
    add	r3, #128
    ldrh	r2, [r3, #0]
    lsl	r0, r2, #23
    lsr	r0, r0, #23
    sub	r0, #4
    ldr	r6, =0x000001FF
    add	r1, r6, #0
    b	.L_loop
    .ltorg
.L_case_4:
    ldr	r5, =StudentRankingScreen
    add	r3, r5, #0
    add	r3, #128
    ldr	r2, [r3, #0]
    lsl	r0, r2, #14
    lsr	r0, r0, #23
    add	r0, #16
    ldr	r1, =0x000001FF
    and	r0, r1
    lsl	r0, r0, #9
    ldr	r4, =0xFFFC01FF
    and	r4, r2
    orr	r4, r0
    str	r4, [r3, #0]
    ldr	r0, =REG_BG1HOFS
    lsl	r2, r4, #14
    lsr	r1, r2, #23
    strh	r1, [r0, #0]
    add	r0, #4
    strh	r1, [r0, #0]
    add	r2, r1, #0
    movs	r0, #255
    and	r2, r0
    cmp	r2, #0
    bne	.L_skip_2
    ldr	r0, =0x0003FE00
    and	r4, r0
    cmp	r4, #0
    bne	.L_skip_16
    movs	r0, #1
    strb	r0, [r5, #1]
.L_skip_16:
    strb	r2, [r5, #0]
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    ldr	r4, =StudentRankingScreen
    add	r2, r4, #0
    add	r2, #128
    ldr	r1, [r2, #0]
    lsl	r0, r1, #14
    lsr	r0, r0, #23
    sub	r0, #16
    lsl	r0, r0, #23
    lsr	r0, r0, #14
    ldr	r3, =0xFFFC01FF
    and	r3, r1
    orr	r3, r0
    str	r3, [r2, #0]
    ldr	r0, =REG_BG1HOFS
    lsl	r2, r3, #14
    lsr	r1, r2, #23
    strh	r1, [r0, #0]
    add	r0, #4
    strh	r1, [r0, #0]
    add	r2, r1, #0
    movs	r0, #255
    and	r2, r0
    cmp	r2, #0
    bne	.L_skip_2
    ldr	r0, =0x0003FE00
    and	r3, r0
    cmp	r3, #0
    bne	.L_skip_17
    movs	r0, #1
    strb	r0, [r4, #1]
.L_skip_17:
    strb	r2, [r4, #0]
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
