.file "_F_08005640.S"
.thumb
F_08005640:
    push	{r4, r5, lr}
    ldr	r4, =SysState
    ldr	r0, =0x0000022A
    add	r5, r4, r0
    ldrh	r2, [r5, #0]
    lsl	r0, r2, #22
    lsr	r1, r0, #24
    cmp	r1, #100
    beq	.L_skip
    cmp	r1, #100
    bgt	.L_skip_2
    cmp	r1, #0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r1, #101
    beq	.L_skip_5
    b	.L_skip_4
.L_skip_3:
    movs	r3, #131
    lsl	r3, r3, #2
    add	r0, r4, r3
    strh	r1, [r0, #0]
    ldr	r1, =SysState_unk_20A
    add	r0, r4, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #77
    bne	.L_skip_4
    ldr	r0, =0xFFFFFC03
    and	r0, r2
    movs	r2, #200
    lsl	r2, r2, #1
    add	r1, r2, #0
    b	.L_skip_6
    .ltorg
.L_skip:
    movs	r0, #1
    bl	F_080B0314
    cmp	r0, #0
    beq	.L_skip_7
    ldrh	r2, [r5, #0]
    lsl	r1, r2, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFC03
    and	r0, r2
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    bl	F_080B07A4
    cmp	r0, #0
    beq	.L_skip_7
    bl	F_080ABAB0
    movs	r3, #131
    lsl	r3, r3, #2
    add	r1, r4, r3
    strh	r0, [r1, #0]
    ldr	r0, =0xFFFFFC03
    ldrh	r1, [r5, #0]
    and	r0, r1
    movs	r1, #4
.L_skip_6:
    orr	r0, r1
    strh	r0, [r5, #0]
.L_skip_7:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_4:
    bl	F_08022B6C
    bl	F_080061E8
    ldr	r0, =UnkRam_02020C88
    movs	r1, #8
    bl	FastClearMemory
    ldr	r0, =SysState
    ldr	r2, =SysState_unk_20A
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    cmp	r0, #80
    beq	.L_skip_8
    cmp	r0, #80
    bgt	.L_skip_9
    cmp	r0, #65
    beq	.L_skip_8
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    cmp	r0, #129
    beq	.L_skip_11
    b	.L_skip_10
.L_skip_8:
    ldr	r1, =UnkRam_02019EE0
    movs	r0, #1
    ldrb	r3, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    ldr	r1, =UnkRam_02019EE0
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    b	.L_skip_12
    .ltorg
.L_skip_10:
    bl	F_080103A8
    movs	r0, #0
    bl	F_08010270
    ldr	r4, =SysState
    movs	r3, #130
    lsl	r3, r3, #2
    add	r0, r4, r3
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r0, r0, #26
    bl	F_08072944
    movs	r0, #1
    bl	F_08010270
    movs	r0, #1
    movs	r1, #8
    bl	F_08010060
    ldr	r0, =SysState_unk_20A
    add	r4, r4, r0
    ldrh	r0, [r4, #0]
    cmp	r0, #79
    beq	.L_skip_13
    cmp	r0, #79
    bgt	.L_skip_14
    cmp	r0, #75
    beq	.L_skip_15
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_14:
    cmp	r0, #81
    beq	.L_skip_17
    cmp	r0, #83
    beq	.L_skip_18
    b	.L_skip_16
.L_skip_15:
    movs	r4, #0
.L_loop:
    add	r0, r4, #0
    ldr	r1, =deck_story_exodia_board + 0xB0
    movs	r2, #34
    bl	F_0800557C
    add	r0, r4, #0
    bl	F_08010270
    add	r0, r4, #0
    movs	r1, #8
    bl	F_08010060
    add	r4, #1
    cmp	r4, #1
    ble	.L_loop
    b	.L_skip_16
    .ltorg
.L_skip_13:
    ldr	r1, =deck_story_ojama
    movs	r0, #1
    movs	r2, #26
    b	.L_skip_19
    .ltorg
.L_skip_17:
    ldr	r1, =deck_story_yugi
    movs	r0, #1
    movs	r2, #27
.L_skip_19:
    bl	F_0800557C
    movs	r0, #1
    bl	F_08010270
    movs	r0, #1
    movs	r1, #8
    bl	F_08010060
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_18:
    movs	r4, #0
.L_loop_2:
    add	r0, r4, #0
    ldr	r1, =deck_story_exodia_board
    movs	r2, #22
    bl	F_0800557C
    add	r0, r4, #0
    bl	F_08010270
    add	r0, r4, #0
    movs	r1, #8
    bl	F_08010060
    add	r4, #1
    cmp	r4, #1
    ble	.L_loop_2
.L_skip_16:
    movs	r0, #0
    bl	F_08025664
    ldr	r2, =DuelState
    ldr	r1, =0x00000437
    add	r3, r2, r1
    movs	r0, #16
    neg	r0, r0
    movs	r1, #32
    strb	r1, [r3, #0]
    ldrb	r3, [r2, #0]
    and	r0, r3
    movs	r1, #6
    orr	r0, r1
    strb	r0, [r2, #0]
.L_skip_12:
    movs	r0, #1
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
