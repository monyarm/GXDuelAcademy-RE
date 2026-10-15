.file "_F_080C84A0.S"
.thumb
    push	{r4, r5, r6, lr}
    ldr	r4, =UnkRam_02019D70
    ldrb	r0, [r4, #1]
    cmp	r0, #3
    beq	.L_skip
    bl	F_080C6EF8
.L_skip:
    ldrb	r0, [r4, #1]
    cmp	r0, #4
    bls	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
.L_case:
    ldr	r6, =UnkRam_02019D70
    movs	r1, #2
    neg	r1, r1
    ldrb	r2, [r6, #8]
    and	r1, r2
    strb	r1, [r6, #8]
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #3
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    b	.L_skip_6
    .ltorg
.L_skip_4:
    movs	r0, #8
    and	r1, r0
    cmp	r1, #0
    beq	.L_skip_7
.L_loop:
    ldr	r1, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #3
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
.L_loop_2:
    movs	r0, #2
    bl	F_080E6D88
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    movs	r0, #23
    movs	r1, #4
    movs	r2, #1
    movs	r3, #2
    bl	F_080DEF70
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
    ldr	r5, =0x00002008
    ldr	r4, =str_card_details
    movs	r0, #2
    movs	r1, #5
    add	r2, r5, #0
    add	r3, r4, #0
    bl	F_080E03B8
    movs	r0, #2
    movs	r1, #5
    movs	r2, #7
    add	r3, r4, #0
    bl	F_080E03B8
    ldr	r0, =0x00000C08
    add	r4, r4, r0
    movs	r0, #2
    movs	r1, #21
    add	r2, r5, #0
    add	r3, r4, #0
    bl	F_080E03B8
    movs	r0, #2
    movs	r1, #21
    movs	r2, #7
    add	r3, r4, #0
    bl	F_080E03B8
    ldr	r0, =OBJ_VRAM + 0xC00
    movs	r1, #0
    bl	F_080E0EA4
.L_skip_6:
    ldrb	r0, [r6, #1]
    add	r0, #1
    strb	r0, [r6, #1]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldr	r4, =UnkRam_02019D70
    ldrb	r2, [r4, #8]
    movs	r0, #2
    and	r0, r2
    cmp	r0, #0
    bne	.L_loop
    ldr	r0, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    movs	r0, #192
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_8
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
.L_skip_5:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    cmp	r0, #0
    beq	.L_skip_9
    cmp	r0, #1
    beq	.L_loop_2
    b	.L_skip_5
.L_skip_9:
    ldrh	r0, [r4, #4]
    ldr	r2, =UnkRam_0203B0C0
    ldr	r3, =ScreenWork
    movs	r1, #0
    bl	F_08003B5C
    movs	r0, #1
    bl	F_080E6D88
    ldrb	r0, [r4, #1]
    add	r0, #1
    strb	r0, [r4, #1]
    b	.L_skip_5
    .ltorg
.L_case_3:
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E25BC
    cmp	r0, #0
    beq	.L_skip_5
    bl	BgResetOffsets
    ldr	r1, =UnkRam_02019D70
    ldrb	r0, [r1, #1]
    add	r0, #1
    strb	r0, [r1, #1]
    b	.L_skip_5
    .ltorg
.L_case_4:
    bl	F_08003BDC
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_5
    movs	r0, #1
    bl	F_080C7AA4
    ldr	r1, =UnkRam_02019D70
    ldrb	r0, [r1, #1]
    add	r0, #1
    strb	r0, [r1, #1]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E2634
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r1, =UnkRam_02019D70
    movs	r0, #1
    strb	r0, [r1, #1]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    push	{lr}
    bl	F_080C6EF8
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E25BC
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    pop	{r1}
    bx	r1
    .ltorg
