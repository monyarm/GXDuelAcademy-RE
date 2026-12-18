.file "_F_080C40C8.S"
.thumb
F_080C40C8:
    push	{r4, r5, r6, lr}
    movs	r6, #0
    movs	r5, #0
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #64
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r3, =UnkRam_02019D50
    ldrb	r2, [r3, #0]
    movs	r0, #7
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip
    lsl	r0, r2, #29
    lsr	r0, r0, #29
    sub	r0, #1
    movs	r1, #7
    and	r0, r1
    movs	r1, #8
    neg	r1, r1
    and	r1, r2
    orr	r1, r0
    strb	r1, [r3, #0]
    movs	r0, #0
    bl	F_080E6D88
.L_skip:
    ldr	r1, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #128
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r1, =UnkRam_02019D50
    ldrb	r2, [r1, #0]
    lsl	r0, r2, #29
    lsr	r3, r0, #29
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    add	r4, r1, #0
    cmp	r0, #74
    bne	.L_skip_3
    cmp	r3, #3
    ble	.L_skip_4
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    cmp	r3, #2
    bgt	.L_skip_2
.L_skip_4:
    ldrb	r2, [r4, #0]
    lsl	r1, r2, #29
    lsr	r1, r1, #29
    add	r1, #1
    movs	r0, #7
    and	r1, r0
    movs	r0, #8
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #0]
    movs	r0, #0
    bl	F_080E6D88
.L_skip_2:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #32
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r3, =UnkRam_02019D50
    ldrb	r2, [r3, #0]
    movs	r0, #7
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_6
    movs	r0, #24
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_5
    lsl	r0, r2, #27
    lsr	r0, r0, #30
    sub	r0, #1
    movs	r1, #3
    and	r0, r1
    lsl	r0, r0, #3
    movs	r1, #25
    neg	r1, r1
    and	r1, r2
    orr	r1, r0
    strb	r1, [r3, #0]
    movs	r0, #0
    bl	F_080E6D88
    b	.L_skip_5
    .ltorg
.L_skip_6:
    movs	r6, #1
    movs	r5, #1
.L_skip_5:
    ldr	r1, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #16
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r3, =UnkRam_02019D50
    ldrb	r2, [r3, #0]
    movs	r0, #7
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_8
    lsl	r1, r2, #27
    lsr	r0, r1, #30
    cmp	r0, #2
    bhi	.L_skip_7
    add	r0, #1
    movs	r1, #3
    and	r0, r1
    lsl	r0, r0, #3
    movs	r1, #25
    neg	r1, r1
    and	r1, r2
    orr	r1, r0
    strb	r1, [r3, #0]
    movs	r0, #0
    bl	F_080E6D88
    b	.L_skip_7
    .ltorg
.L_skip_8:
    movs	r6, #1
    movs	r5, #0
.L_skip_7:
    cmp	r6, #0
    beq	.L_skip_9
    ldr	r3, =UnkRam_02019D50
    ldrb	r2, [r3, #0]
    lsl	r0, r2, #29
    lsr	r0, r0, #29
    cmp	r0, #2
    beq	.L_skip_10
    cmp	r0, #2
    bgt	.L_skip_11
    cmp	r0, #1
    beq	.L_skip_12
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    cmp	r0, #3
    beq	.L_skip_13
    cmp	r0, #4
    beq	.L_skip_14
    b	.L_skip_9
.L_skip_12:
    lsl	r0, r2, #26
    lsr	r0, r0, #31
    cmp	r0, r5
    beq	.L_skip_9
    lsl	r1, r5, #5
    movs	r0, #33
    neg	r0, r0
    b	.L_skip_15
.L_skip_10:
    lsl	r0, r2, #25
    lsr	r0, r0, #31
    cmp	r0, r5
    beq	.L_skip_9
    lsl	r1, r5, #6
    movs	r0, #65
    neg	r0, r0
    b	.L_skip_15
.L_skip_13:
    lsl	r0, r2, #24
    lsr	r0, r0, #31
    cmp	r0, r5
    beq	.L_skip_9
    lsl	r1, r5, #7
    movs	r0, #127
.L_skip_15:
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #0]
    movs	r0, #0
    bl	F_080E6D88
    b	.L_skip_9
.L_skip_14:
    ldrb	r1, [r3, #1]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    cmp	r0, r5
    beq	.L_skip_9
    movs	r0, #2
    neg	r0, r0
    and	r0, r1
    orr	r0, r5
    strb	r0, [r3, #1]
    movs	r0, #0
    bl	F_080E6D88
.L_skip_9:
    bl	F_080C40B4
    ldr	r0, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_16
    bl	F_080C38E4
    movs	r0, #1
    b	.L_skip_17
    .ltorg
.L_skip_16:
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_18
    movs	r0, #0
    b	.L_return
.L_skip_18:
    movs	r0, #2
.L_skip_17:
    bl	F_080E6D88
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
