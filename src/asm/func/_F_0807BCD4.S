.file "_F_0807BCD4.S"
.thumb
F_0807BCD4:
    push	{r4, lr}
    lsl	r0, r0, #16
    lsl	r1, r0, #8
    lsr	r4, r0, #24
    ldr	r3, =field_positions_2
    lsr	r1, r1, #21
    sub	r2, r4, #1
    lsl	r0, r2, #3
    add	r0, r0, r2
    lsl	r0, r0, #3
    add	r1, r1, r0
    add	r0, r1, r3
    ldrh	r2, [r0, #0]
    add	r3, #4
    add	r1, r1, r3
    ldrh	r1, [r1, #0]
    cmp	r4, #0
    beq	.L_skip
    cmp	r4, #5
    beq	.L_skip_2
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, =PlayerDuelData
    ldrb	r1, [r0, #27]
    lsr	r2, r1, #7
    movs	r1, #63
    ldrb	r0, [r0, #28]
    and	r1, r0
    lsl	r0, r1, #1
    orr	r0, r2
    cmp	r0, #10
    bls	.L_skip_4
    movs	r0, #10
.L_skip_4:
    cmp	r0, #5
    bhi	.L_skip_5
    ldr	r1, =DuelFieldState
    add	r1, #42
    ldrb	r2, [r1, #0]
    lsl	r0, r2, #1
    add	r0, r0, r2
    lsl	r0, r0, #19
    movs	r1, #154
    lsl	r1, r1, #15
    add	r0, r0, r1
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    sub	r1, r0, #1
    movs	r0, #95
    bl	__divsi3
    ldr	r1, =DuelFieldState
    add	r1, #42
    ldrb	r1, [r1, #0]
    mul	r0, r1
    add	r0, #77
    lsl	r0, r0, #16
.L_skip_6:
    lsr	r2, r0, #16
    movs	r1, #122
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r1, =PlayerDuelData
    ldr	r2, =UnkRam_02024D73 - PlayerDuelData
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsr	r2, r0, #7
    ldr	r0, =UnkRam_02024D74 - PlayerDuelData
    add	r1, r1, r0
    movs	r0, #63
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #10
    bls	.L_skip_7
    movs	r0, #10
.L_skip_7:
    cmp	r0, #5
    bhi	.L_skip_8
    ldr	r0, =DuelFieldState
    add	r0, #42
    ldrb	r2, [r0, #0]
    lsl	r1, r2, #1
    add	r1, r1, r2
    lsl	r1, r1, #3
    b	.L_skip_9
    .ltorg
.L_skip_8:
    sub	r1, r0, #1
    movs	r0, #95
    bl	__divsi3
    ldr	r1, =DuelFieldState
    add	r1, #42
    ldrb	r1, [r1, #0]
    mul	r1, r0
.L_skip_9:
    movs	r0, #172
    sub	r0, r0, r1
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    movs	r1, #0
.L_skip_3:
    sub	r0, r4, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #3
    bhi	.L_skip_10
    sub	r0, r2, #4
    lsl	r0, r0, #16
    lsr	r2, r0, #16
.L_skip_10:
    cmp	r4, #5
    bne	.L_skip_11
    add	r0, r2, #4
    lsl	r0, r0, #16
    lsr	r2, r0, #16
.L_skip_11:
    lsl	r0, r1, #16
    orr	r2, r0
    add	r0, r2, #0
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
