.file "calculatePlayerRank.S"
.thumb
CalculatePlayerRank:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    bl	GetTimedDuelClearCount
    add	r7, r0, #0
    bl	GetWrittenExamHighScore
    mov	r8, r0
    movs	r0, #0
    movs	r1, #1
    bl	GetDuelStatByType
    add	r6, r0, #0
    lsl	r4, r6, #5
    sub	r4, r4, r6
    lsl	r4, r4, #2
    add	r4, r4, r6
    lsl	r4, r4, #3
    movs	r0, #0
    movs	r1, #6
    bl	GetDuelStatByType
    add	r1, r0, #0
    add	r0, r4, #0
    bl	BiosDiv
    lsl	r0, r7, #5
    sub	r0, r0, r7
    lsl	r0, r0, #2
    add	r0, r0, r7
    lsl	r0, r0, #3
    movs	r1, #200
    bl	BiosDiv
    movs	r0, #0
    bl	GetCardCollectionCount
    movs	r2, #0
    ldr	r1, =card_total_number
    ldrh	r1, [r1, #0]
    cmp	r0, r1
    bne	.L_skip
    movs	r2, #1
.L_skip:
    mov	r9, r2
    movs	r5, #0
    cmp	r2, #1
    beq	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    mov	r0, r8
    cmp	r0, #100
    bne	.L_skip_4
    cmp	r7, #119
    bls	.L_skip_4
    cmp	r6, #199
    bls	.L_skip_4
    movs	r0, #1
    movs	r1, #1
    bl	GetDuelStatByType
    cmp	r0, #9
    ble	.L_skip_4
    movs	r0, #2
    movs	r1, #1
    bl	GetDuelStatByType
    cmp	r0, #9
    ble	.L_skip_4
    movs	r0, #3
    movs	r1, #1
    bl	GetDuelStatByType
    cmp	r0, #9
    ble	.L_skip_4
    movs	r0, #4
    movs	r1, #1
    bl	GetDuelStatByType
    cmp	r0, #9
    ble	.L_skip_4
    movs	r0, #5
    movs	r1, #1
    bl	GetDuelStatByType
    cmp	r0, #9
    ble	.L_skip_4
    movs	r0, #6
    movs	r1, #1
    bl	GetDuelStatByType
    cmp	r0, #9
    ble	.L_skip_4
    movs	r0, #7
    movs	r1, #1
    bl	GetDuelStatByType
    cmp	r0, #9
    ble	.L_skip_4
    movs	r0, #8
    movs	r1, #1
    bl	GetDuelStatByType
    cmp	r0, #9
    ble	.L_skip_4
    movs	r0, #9
    movs	r1, #1
    bl	GetDuelStatByType
    cmp	r0, #9
    ble	.L_skip_4
    movs	r0, #10
    movs	r1, #1
    bl	GetDuelStatByType
    cmp	r0, #9
    ble	.L_skip_4
    movs	r0, #11
    movs	r1, #1
    bl	GetDuelStatByType
    cmp	r0, #9
    ble	.L_skip_4
    movs	r0, #14
    movs	r1, #1
    bl	GetDuelStatByType
    cmp	r0, #9
    ble	.L_skip_4
    movs	r0, #15
    movs	r1, #1
    bl	GetDuelStatByType
    cmp	r0, #9
    ble	.L_skip_4
    movs	r0, #16
    movs	r1, #1
    bl	GetDuelStatByType
    cmp	r0, #9
    ble	.L_skip_4
    movs	r0, #17
    movs	r1, #1
    bl	GetDuelStatByType
    cmp	r0, #9
    ble	.L_skip_4
    movs	r0, #18
    movs	r1, #1
    bl	GetDuelStatByType
    add	r4, r0, #0
    movs	r0, #22
    movs	r1, #1
    bl	GetDuelStatByType
    add	r4, r4, r0
    cmp	r4, #9
    ble	.L_skip_4
    movs	r0, #19
    movs	r1, #1
    bl	GetDuelStatByType
    add	r4, r0, #0
    movs	r0, #20
    movs	r1, #1
    bl	GetDuelStatByType
    add	r4, r4, r0
    cmp	r4, #9
    ble	.L_skip_4
    movs	r0, #21
    movs	r1, #1
    bl	GetDuelStatByType
    cmp	r0, #9
    ble	.L_skip_4
    movs	r5, #2
.L_skip_4:
    mov	r1, r9
    cmp	r1, #1
    bne	.L_skip_3
    mov	r0, r8
    cmp	r0, #100
    bne	.L_skip_5
    cmp	r7, #79
    bls	.L_skip_5
    cmp	r6, #99
    bls	.L_skip_5
    movs	r0, #4
    orr	r5, r0
.L_skip_5:
    mov	r1, r9
    cmp	r1, #1
    bne	.L_skip_3
    movs	r0, #8
    orr	r5, r0
    lsl	r0, r5, #16
    lsr	r5, r0, #16
.L_skip_3:
    mov	r0, r8
    cmp	r0, #100
    bne	.L_skip_6
    movs	r0, #16
    orr	r5, r0
    lsl	r0, r5, #16
    lsr	r5, r0, #16
.L_skip_6:
    cmp	r7, #39
    bls	.L_skip_7
    movs	r0, #32
    orr	r5, r0
    lsl	r0, r5, #16
    lsr	r5, r0, #16
.L_skip_7:
    cmp	r6, #99
    bls	.L_skip_8
    movs	r0, #64
    orr	r5, r0
    lsl	r0, r5, #16
    lsr	r5, r0, #16
.L_skip_8:
    cmp	r6, #49
    bls	.L_skip_9
    mov	r1, r8
    cmp	r1, #49
    bls	.L_skip_9
    movs	r0, #128
    orr	r5, r0
    lsl	r0, r5, #16
    lsr	r5, r0, #16
.L_skip_9:
    mov	r0, r8
    cmp	r0, #24
    bls	.L_skip_10
    movs	r1, #128
    lsl	r1, r1, #1
    add	r0, r1, #0
    orr	r5, r0
    lsl	r0, r5, #16
    lsr	r5, r0, #16
.L_skip_10:
    cmp	r6, #29
    bls	.L_skip_11
    movs	r1, #128
    lsl	r1, r1, #2
    add	r0, r1, #0
    orr	r5, r0
    lsl	r0, r5, #16
    lsr	r5, r0, #16
.L_skip_11:
    cmp	r6, #9
    bls	.L_skip_12
    movs	r1, #128
    lsl	r1, r1, #3
    add	r0, r1, #0
    orr	r5, r0
    lsl	r0, r5, #16
    lsr	r5, r0, #16
    movs	r1, #128
    lsl	r1, r1, #4
    add	r0, r1, #0
    orr	r5, r0
    lsl	r0, r5, #16
    lsr	r5, r0, #16
.L_skip_12:
    bl	F_080E95A4
    cmp	r0, #0
    beq	.L_skip_13
    movs	r1, #128
    lsl	r1, r1, #4
    add	r0, r1, #0
    orr	r5, r0
    lsl	r0, r5, #16
    lsr	r5, r0, #16
.L_skip_13:
    movs	r1, #128
    lsl	r1, r1, #5
    add	r0, r1, #0
    orr	r5, r0
    lsl	r0, r5, #16
    lsr	r5, r0, #16
    movs	r3, #1
.L_loop_2:
    movs	r2, #1
    add	r1, r3, #0
    cmp	r3, #11
    bgt	.L_skip_14
    movs	r4, #1
.L_loop:
    add	r0, r4, #0
    lsl	r0, r1
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_15
    movs	r2, #0
.L_skip_15:
    add	r1, #1
    cmp	r1, #11
    bgt	.L_skip_14
    cmp	r2, #0
    bne	.L_loop
.L_skip_14:
    cmp	r2, #0
    beq	.L_skip_16
    add	r0, r3, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    add	r3, #1
    cmp	r3, #11
    ble	.L_loop_2
    movs	r0, #12
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
