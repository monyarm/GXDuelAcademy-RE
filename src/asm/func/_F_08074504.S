.file "_F_08074504.S"
.thumb
F_08074504:
    push	{r4, r5, lr}
    ldr	r5, =UnkRam_02019EF0
    ldrb	r4, [r5, #2]
    cmp	r4, #4
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    cmp	r4, #4
    bgt	.L_skip_3
    cmp	r4, #1
    beq	.L_skip_4
    cmp	r4, #1
    bgt	.L_skip_5
    cmp	r4, #0
    beq	.L_skip_6
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    cmp	r4, #2
    beq	.L_skip_8
    cmp	r4, #3
    beq	.L_skip_9
    b	.L_skip_7
.L_skip_3:
    cmp	r4, #50
    beq	.L_skip_10
    cmp	r4, #50
    bgt	.L_skip_11
    cmp	r4, #30
    beq	.L_skip_12
    b	.L_skip_7
.L_skip_11:
    cmp	r4, #51
    beq	.L_skip_13
    cmp	r4, #100
    beq	.L_skip_14
    b	.L_skip_7
.L_skip_6:
    ldr	r0, =PlayerDuelData
    ldr	r1, =0x0000562C
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_15
    movs	r0, #30
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    bl	F_08075848
    cmp	r0, #0
    beq	.L_skip_17
    movs	r0, #100
    strb	r0, [r5, #2]
    strb	r4, [r5, #3]
.L_skip_17:
    movs	r0, #0
    b	.L_return
.L_skip_4:
    bl	F_08073C64
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_17
    movs	r0, #0
    strb	r0, [r5, #2]
    strb	r0, [r5, #3]
    b	.L_skip_17
.L_skip_8:
    movs	r0, #0
    bl	F_0807414C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_17
    movs	r0, #0
    strb	r0, [r5, #2]
    strb	r0, [r5, #3]
    b	.L_skip_17
.L_skip_9:
    bl	F_08073534
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_7
    movs	r0, #0
    strb	r0, [r5, #3]
    movs	r0, #100
.L_skip_16:
    strb	r0, [r5, #2]
    b	.L_skip_17
.L_skip_12:
    bl	F_08073534
    lsl	r0, r0, #16
    b	.L_skip_7
.L_skip_10:
    ldr	r3, =PlayerDuelData
    ldrb	r4, [r5, #5]
    movs	r1, #127
    add	r2, r4, #0
    add	r0, r2, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r2, r0
    lsl	r2, r2, #24
    lsr	r2, r2, #31
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    cmp	r0, #128
    bne	.L_skip_13
    add	r1, r4, #0
    movs	r0, #1
    bl	F_08079200
    cmp	r0, #0
    bne	.L_skip_7
.L_skip_13:
    ldr	r0, =UnkRam_02019EF0
    movs	r1, #0
    strb	r1, [r0, #3]
    movs	r1, #100
    strb	r1, [r0, #2]
    b	.L_skip_17
    .ltorg
.L_skip_2:
    movs	r0, #100
    strb	r0, [r5, #2]
.L_skip_14:
    movs	r0, #1
    bl	F_0807414C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_17
    ldr	r0, =UnkRam_02019EF0
    movs	r2, #0
    movs	r1, #100
    strb	r1, [r0, #2]
    strb	r2, [r0, #3]
    b	.L_skip_17
    .ltorg
.L_skip_7:
    movs	r0, #1
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
