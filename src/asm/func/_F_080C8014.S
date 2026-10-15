.file "_F_080C8014.S"
.thumb
    push	{r4, lr}
    ldr	r4, =UnkRam_02019D70
    ldrb	r0, [r4, #1]
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r0, #2
    beq	.L_skip_5
    cmp	r0, #3
    beq	.L_skip_6
    b	.L_skip_4
.L_skip_3:
    bl	F_080C6EF8
    ldr	r0, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    movs	r0, #192
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    ldrh	r0, [r4, #2]
    cmp	r0, #0
    beq	.L_skip_8
    ldrb	r2, [r4, #8]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    movs	r1, #1
    bic	r1, r0
    movs	r0, #2
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #8]
    movs	r0, #0
    bl	F_080E6D88
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    movs	r0, #3
    bl	F_080E6D88
    b	.L_skip_9
.L_skip_7:
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_10
    movs	r0, #3
    strb	r0, [r4, #0]
    movs	r0, #2
    bl	F_080E6D88
    b	.L_skip_4
.L_skip_10:
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_9
    ldrb	r1, [r4, #8]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    cmp	r0, #0
    beq	.L_skip_11
    cmp	r0, #1
    beq	.L_skip_12
    b	.L_skip_9
.L_skip_11:
    movs	r0, #1
    bl	F_080E6D88
    ldrb	r0, [r4, #1]
    add	r0, #1
    b	.L_skip_13
.L_skip_12:
    ldrh	r0, [r4, #2]
    cmp	r0, #0
    beq	.L_skip_9
    movs	r0, #1
    bl	F_080E6D88
    b	.L_skip_4
.L_skip:
    bl	F_080C6EF8
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E25BC
    cmp	r0, #0
    beq	.L_skip_9
    ldrb	r0, [r4, #1]
    add	r0, #1
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r0, #0
    bl	F_080B0314
    cmp	r0, #0
    beq	.L_skip_9
    ldrb	r0, [r4, #1]
    add	r0, #1
    b	.L_skip_13
.L_skip_6:
    bl	F_080B07A4
    cmp	r0, #0
    beq	.L_skip_9
    bl	F_080ABAB0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_14
    bl	F_080ABAB0
    strh	r0, [r4, #2]
.L_skip_14:
    movs	r0, #0
    strb	r0, [r4, #0]
.L_skip_13:
    strb	r0, [r4, #1]
.L_skip_9:
    movs	r0, #0
    b	.L_return
.L_skip_4:
    movs	r0, #1
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    bl	F_080C6EF8
    ldr	r0, =UnkRam_02019D70
    ldrb	r0, [r0, #1]
    cmp	r0, #6
    bls	.L_skip_15
    b	.L_skip_16
.L_skip_15:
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
    .word .L_case_6
    .word .L_case_7
.L_case:
    ldr	r4, =UnkRam_02019D94
    add	r0, r4, #0
    movs	r1, #3
    movs	r2, #1
    bl	F_080E46C0
    sub	r4, #36
    b	.L_skip_17
    .ltorg
.L_case_2:
    ldr	r3, =UnkRam_02019D70
    ldrh	r2, [r3, #8]
    lsr	r1, r2, #4
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    sub	r1, #8
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, =0xFFFFF00F
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #8]
    lsl	r0, r0, #20
    asr	r0, r0, #24
    cmp	r0, #0
    bge	.L_skip_18
    neg	r0, r0
.L_skip_18:
    cmp	r0, #47
    ble	.L_skip_19
    ldrb	r0, [r3, #1]
    add	r0, #1
    strb	r0, [r3, #1]
.L_skip_19:
    movs	r0, #0
    strh	r0, [r3, #6]
    b	.L_return_2
    .ltorg
.L_case_3:
    bl	F_080293DC
    ldr	r1, =UnkRam_03000270
    ldr	r0, =0x0000042C
    add	r1, r1, r0
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_20
    ldr	r0, =REG_SIOCNT
    ldrh	r1, [r0, #0]
    movs	r0, #8
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_20
    ldr	r2, =UnkRam_02019D70
    ldrh	r0, [r2, #6]
    add	r0, #1
    strh	r0, [r2, #6]
    lsl	r0, r0, #16
    movs	r1, #240
    lsl	r1, r1, #17
    cmp	r0, r1
    bhi	.L_skip_21
    ldr	r1, =PlayerDuelData
    ldr	r3, =0x00005630
    add	r1, r1, r3
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_22
.L_skip_21:
    movs	r0, #2
    ldrb	r1, [r2, #8]
    orr	r0, r1
    strb	r0, [r2, #8]
    b	.L_skip_16
    .ltorg
.L_skip_20:
    ldr	r1, =SysState
    movs	r2, #224
    lsl	r2, r2, #1
    add	r1, r1, r2
    ldr	r0, [r1, #0]
    ldr	r3, =0x0000082C
    add	r0, r0, r3
    movs	r2, #0
    strh	r2, [r0, #0]
    ldr	r0, [r1, #0]
    ldr	r1, =0x0000082E
    add	r0, r0, r1
    strh	r2, [r0, #0]
    ldr	r0, =UnkRam_02019D70
    strh	r2, [r0, #6]
    ldrb	r1, [r0, #1]
    add	r1, #1
    strb	r1, [r0, #1]
.L_skip_22:
    movs	r0, #0
    b	.L_return_2
    .ltorg
.L_case_4:
    ldr	r2, =SysState
    movs	r3, #224
    lsl	r3, r3, #1
    add	r6, r2, r3
    ldr	r1, [r6, #0]
    ldr	r0, =0x000004A4
    add	r1, r1, r0
    movs	r3, #1
    add	r0, r3, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    add	r7, r2, #0
    cmp	r0, #0
    bne	.L_skip_23
    ldr	r1, =PlayerDuelData
    ldr	r2, =0x00005630
    add	r1, r1, r2
    add	r0, r3, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_24
.L_skip_23:
    ldr	r1, =UnkRam_02019D70
    movs	r0, #2
    ldrb	r3, [r1, #8]
    orr	r0, r3
    strb	r0, [r1, #8]
    b	.L_skip_16
    .ltorg
.L_skip_24:
    ldr	r0, =UnkRam_02019D70
    ldrh	r1, [r0, #6]
    add	r1, #1
    strh	r1, [r0, #6]
    lsl	r1, r1, #16
    movs	r2, #240
    lsl	r2, r2, #17
    add	r5, r0, #0
    cmp	r1, r2
    bls	.L_skip_25
    movs	r0, #2
    ldrb	r1, [r5, #8]
    orr	r0, r1
    strb	r0, [r5, #8]
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_25:
    ldr	r1, =UnkRam_03000270
    ldr	r2, =0x0000042C
    add	r1, r1, r2
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_26
    movs	r3, #253
    lsl	r3, r3, #1
    add	r0, r7, r3
    ldrh	r0, [r0, #0]
    movs	r1, #120
    bl	FastModulo
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    cmp	r4, #0
    bne	.L_skip_26
    bl	F_080293DC
    ldr	r0, [r6, #0]
    ldr	r1, =0x0000082C
    add	r0, r0, r1
    strh	r4, [r0, #0]
    ldr	r0, [r6, #0]
    ldr	r2, =0x0000082E
    add	r0, r0, r2
    strh	r4, [r0, #0]
    b	.L_skip_22
    .ltorg
.L_skip_26:
    ldrh	r0, [r5, #2]
    movs	r3, #224
    lsl	r3, r3, #1
    add	r4, r7, r3
    ldr	r1, [r4, #0]
    ldr	r2, =0x0000082C
    add	r1, r1, r2
    ldrh	r1, [r1, #0]
    bl	F_080DBC48
    ldr	r4, [r4, #0]
    ldr	r3, =0x0000082E
    add	r0, r4, r3
    ldrh	r0, [r0, #0]
    ldrh	r1, [r5, #2]
    cmp	r0, r1
    beq	.L_skip_27
    b	.L_skip_22
.L_skip_27:
    ldr	r2, =0x0000082C
    add	r0, r4, r2
    ldrh	r0, [r0, #0]
    strh	r0, [r5, #4]
    b	.L_skip_28
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    ldr	r0, =SysState
    movs	r3, #224
    lsl	r3, r3, #1
    add	r0, r0, r3
    ldr	r2, [r0, #0]
    ldr	r0, =0x000004A4
    add	r1, r2, r0
    movs	r3, #1
    add	r0, r3, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_29
    ldr	r1, =PlayerDuelData
    ldr	r0, =0x00005630
    add	r1, r1, r0
    add	r0, r3, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_30
.L_skip_29:
    ldr	r1, =UnkRam_02019D70
    movs	r0, #2
    ldrb	r2, [r1, #8]
    orr	r0, r2
    strb	r0, [r1, #8]
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_30:
    ldr	r4, =UnkRam_02019D70
    ldrh	r0, [r4, #2]
    ldr	r3, =0x0000082C
    add	r1, r2, r3
    ldrh	r1, [r1, #0]
    bl	F_080DBC48
    ldrh	r0, [r4, #2]
    ldrh	r1, [r4, #4]
    bl	F_080C7F80
    b	.L_skip_17
    .ltorg
.L_case_6:
    ldr	r5, =UnkRam_02019D70
    ldrh	r0, [r5, #2]
    ldr	r1, =SysState
    movs	r2, #224
    lsl	r2, r2, #1
    add	r1, r1, r2
    ldr	r1, [r1, #0]
    ldr	r3, =0x0000082C
    add	r1, r1, r3
    ldrh	r1, [r1, #0]
    bl	F_080DBC48
    movs	r0, #2
    ldrb	r1, [r5, #8]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_31
    movs	r0, #15
    movs	r1, #2
    bl	F_080DEE70
    ldr	r1, =TextState
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r1, #8]
    and	r0, r2
    strb	r0, [r1, #8]
    ldr	r2, =font_desc_glyphs
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    str	r0, [r1, #4]
    ldr	r2, =0x00002008
    ldr	r4, =str_traded_cards
    movs	r0, #2
    movs	r1, #3
    add	r3, r4, #0
    bl	F_080E03B8
    movs	r0, #2
    movs	r1, #3
    movs	r2, #7
    add	r3, r4, #0
    bl	F_080E03B8
    ldr	r0, =VRAM + 0x6040
    movs	r1, #0
    bl	F_080E0A84
    ldrh	r0, [r5, #4]
    bl	F_080C7298
.L_skip_28:
    ldrb	r0, [r5, #1]
    add	r0, #1
    strb	r0, [r5, #1]
    b	.L_skip_22
    .ltorg
.L_case_7:
    ldr	r4, =UnkRam_02019D70
    ldrh	r0, [r4, #2]
    ldr	r1, =SysState
    movs	r3, #224
    lsl	r3, r3, #1
    add	r1, r1, r3
    ldr	r1, [r1, #0]
    ldr	r2, =0x0000082C
    add	r1, r1, r2
    ldrh	r1, [r1, #0]
    bl	F_080DBC48
    ldrh	r2, [r4, #8]
    lsr	r1, r2, #4
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    add	r1, #8
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, =0xFFFFF00F
    and	r0, r2
    orr	r0, r1
    strh	r0, [r4, #8]
    lsl	r0, r0, #20
    asr	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip_17
    b	.L_skip_22
.L_skip_17:
    ldrb	r0, [r4, #1]
    add	r0, #1
    strb	r0, [r4, #1]
    b	.L_skip_22
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    bl	F_08029430
.L_skip_31:
    movs	r0, #1
.L_return_2:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
