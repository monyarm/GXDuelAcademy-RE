.file "_F_0807FBA0.S"
.thumb
F_0807FBA0:
    push	{r4, r5, r6, r7, lr}
    add	r4, r0, #0
    ldr	r3, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r2, r4, #0
    mul	r2, r0
    add	r2, r2, r3
    ldrb	r0, [r2, #27]
    lsr	r3, r0, #7
    movs	r0, #63
    ldrb	r2, [r2, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r3
    add	r6, r1, #0
    cmp	r0, #10
    ble	.L_skip
    movs	r0, #10
.L_skip:
    cmp	r6, #9
    ble	.L_skip_2
    movs	r6, #9
.L_skip_2:
    cmp	r4, #0
    beq	.L_skip_3
    cmp	r4, #1
    beq	.L_skip_4
    b	.L_skip_5
    .ltorg
.L_skip_3:
    movs	r7, #122
    movs	r1, #32
    cmp	r0, #5
    ble	.L_skip_6
    sub	r1, r0, #1
    movs	r0, #128
    bl	F_080F240C
    lsl	r0, r0, #24
    lsr	r1, r0, #24
.L_skip_6:
    add	r0, r6, #0
    mul	r0, r1
    add	r0, #56
    b	.L_skip_7
.L_skip_4:
    movs	r5, #172
    ldr	r7, =0x0000FFEF
    movs	r1, #32
    cmp	r0, #5
    ble	.L_skip_8
    sub	r1, r0, #1
    movs	r0, #128
    bl	F_080F240C
    lsl	r0, r0, #24
    lsr	r1, r0, #24
.L_skip_8:
    add	r0, r6, #0
    mul	r0, r1
    sub	r0, r5, r0
.L_skip_7:
    lsl	r0, r0, #16
    lsr	r5, r0, #16
.L_skip_5:
    lsl	r0, r7, #16
    orr	r5, r0
    add	r0, r5, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
