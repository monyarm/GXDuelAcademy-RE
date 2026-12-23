.file "_F_080BA834.S"
.thumb
F_080BA834:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    add	r7, r0, #0
    ldr	r4, =UnkRam_02028250
    ldrb	r0, [r4, #6]
    mov	sl, r0
    ldrh	r1, [r4, #6]
    lsr	r1, r1, #8
    mov	r8, r1
    lsl	r0, r0, #1
    add	r0, sl
    lsl	r0, r0, #1
    add	r5, r0, #2
    lsl	r0, r1, #3
    sub	r0, r0, r1
    lsl	r0, r0, #1
    add	r0, #2
    mov	r9, r0
    ldrb	r2, [r4, #10]
    lsl	r0, r2, #28
    lsr	r0, r0, #28
    str	r0, [sp, #0]
    movs	r0, #18
    movs	r1, #8
    bl	InitTextCanvas
    ldr	r2, =TextState
.ifdef REGION_JP
    @ JP tests the save option bits instead of the cartridge game-code character.
    ldr	r0, =SaveData
    movs	r1, #7
    ldrb	r0, [r0, #0]
    and	r1, r0
    neg	r1, r1
    lsr	r1, r1, #31
    movs	r0, #2
    neg	r0, r0
.else
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r1, r0, #8
    movs	r0, #74
    eor	r1, r0
    neg	r1, r1
    lsr	r1, r1, #31
    sub	r0, #76
.endif
    ldrb	r3, [r2, #8]
    and	r0, r3
    orr	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #8]
    ldr	r3, =font_desc_glyphs
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r1, r1, r0
    add	r1, r1, r3
    ldr	r0, [r1, #0]
    str	r0, [r2, #4]
    movs	r0, #32
    ldrb	r1, [r4, #3]
    orr	r0, r1
    strb	r0, [r4, #3]
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop:
    ldrb	r0, [r7, #0]
    cmp	r0, #36
    beq	.L_skip_2
    cmp	r0, #36
    bgt	.L_skip_3
    cmp	r0, #35
    beq	.L_skip_4
    cmp	r0, #0
    bne	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    cmp	r0, #10
    bne	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    b	.L_skip_9
.L_skip_3:
    cmp	r0, #64
    bne	.L_skip_10
    b	.L_skip_11
.L_skip_10:
    b	.L_skip_9
.L_skip_4:
    add	r7, #1
    ldrb	r0, [r7, #0]
    cmp	r0, #110
    beq	.L_skip_12
    cmp	r0, #110
    bgt	.L_skip_13
    cmp	r0, #107
    beq	.L_skip_14
    b	.L_skip_15
.L_skip_13:
    cmp	r0, #114
    beq	.L_skip_16
    b	.L_skip_15
.L_skip_12:
    movs	r5, #2
    movs	r2, #14
    add	r9, r2
    movs	r3, #0
    mov	sl, r3
    movs	r0, #1
    add	r8, r0
    b	.L_skip_15
.L_skip_16:
    ldr	r1, =UnkRam_02028250
    movs	r0, #1
    ldrb	r2, [r1, #4]
    orr	r0, r2
    strb	r0, [r1, #4]
.L_skip_14:
    ldr	r2, =UnkRam_02028250
    movs	r0, #128
    ldrb	r3, [r2, #3]
    orr	r0, r3
    strb	r0, [r2, #3]
    add	r0, r7, #1
    str	r0, [r2, #12]
    b	.L_skip_17
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    add	r7, #1
    ldrb	r0, [r7, #0]
    cmp	r0, #102
    beq	.L_skip_18
    cmp	r0, #102
    bgt	.L_skip_19
    cmp	r0, #70
    beq	.L_skip_20
    b	.L_skip_15
.L_skip_19:
    cmp	r0, #116
    beq	.L_skip_21
    b	.L_skip_15
.L_skip_18:
    add	r7, #1
    ldrb	r1, [r7, #0]
    sub	r1, #48
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r6, r0, #1
    add	r0, r6, #0
    sub	r0, #48
    add	r7, #1
    ldrb	r1, [r7, #0]
    add	r6, r1, r0
    ldr	r2, =UnkRam_02028250
    mov	ip, r2
    ldrh	r4, [r2, #2]
    lsl	r2, r4, #19
    lsr	r1, r2, #20
    movs	r0, #127
    and	r0, r1
    cmp	r6, r0
    bne	.L_skip_22
    b	.L_skip_15
.L_skip_22:
    add	r0, r1, #0
    ldr	r1, =0x00000F7F
    and	r1, r0
    lsl	r1, r1, #1
    ldr	r3, =0xFFFFE001
    add	r2, r3, #0
    and	r2, r4
    orr	r2, r1
    lsr	r1, r1, #1
    movs	r0, #248
    lsl	r0, r0, #4
    and	r0, r1
    movs	r1, #127
    and	r6, r1
    orr	r0, r6
    lsl	r0, r0, #1
    and	r2, r3
    orr	r2, r0
    mov	r3, ip
    strh	r2, [r3, #2]
    b	.L_skip_15
    .ltorg
.L_skip_20:
    add	r7, #2
.L_skip_23:
    ldrb	r6, [r7, #0]
    sub	r6, #48
    ldr	r0, =UnkRam_02028250
    mov	ip, r0
    ldrh	r2, [r0, #2]
    lsl	r0, r2, #19
    lsr	r0, r0, #20
    ldr	r1, =0x00000F7F
    and	r1, r0
    lsl	r1, r1, #1
    ldr	r4, =0xFFFFE001
    add	r3, r4, #0
    and	r3, r2
    orr	r3, r1
    lsr	r1, r1, #1
    movs	r2, #248
    lsl	r2, r2, #4
    and	r2, r1
    movs	r0, #127
    and	r6, r0
    orr	r2, r6
    lsl	r2, r2, #1
    and	r3, r4
    add	r7, #2
    ldrb	r6, [r7, #0]
    sub	r6, #48
    orr	r3, r2
    lsr	r2, r2, #1
    movs	r0, #255
    and	r0, r2
    movs	r1, #15
    and	r6, r1
    lsl	r1, r6, #8
    orr	r0, r1
    lsl	r0, r0, #1
    and	r3, r4
    orr	r3, r0
    mov	r1, ip
    strh	r3, [r1, #2]
    b	.L_skip_15
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_21:
    add	r7, #1
.L_skip_24:
    ldrb	r1, [r7, #0]
    sub	r1, #48
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r6, r0, #1
    add	r0, r6, #0
    sub	r0, #48
    add	r7, #1
    ldrb	r2, [r7, #0]
    add	r6, r2, r0
    ldr	r3, =UnkRam_02028250
    mov	ip, r3
    ldrh	r4, [r3, #2]
    lsl	r1, r4, #19
    lsr	r0, r1, #28
    cmp	r6, r0
    bne	.L_skip_25
    b	.L_skip_15
.L_skip_25:
    lsr	r1, r1, #20
    ldr	r0, =0x00000F7F
    and	r0, r1
    lsl	r0, r0, #1
    ldr	r3, =0xFFFFE001
    add	r2, r3, #0
    and	r2, r4
    orr	r2, r0
    lsr	r0, r0, #1
    movs	r1, #255
    and	r1, r0
    movs	r0, #15
    and	r6, r0
    lsl	r0, r6, #8
    orr	r1, r0
    lsl	r1, r1, #1
    and	r2, r3
    orr	r2, r1
    mov	r0, ip
    strh	r2, [r0, #2]
    b	.L_skip_15
    .ltorg
.L_skip_6:
    ldr	r0, .L_pool_1
.L_skip_26:
    movs	r1, #128
    ldrb	r2, [r0, #3]
    orr	r1, r2
    movs	r2, #64
    orr	r1, r2
    strb	r1, [r0, #3]
    b	.L_skip_15
.L_pool_1:
    .word UnkRam_02028250
.L_skip_8:
    movs	r5, #2
    movs	r3, #14
    add	r9, r3
    movs	r0, #0
    mov	sl, r0
    movs	r1, #1
    add	r8, r1
    b	.L_skip_15
.L_skip_11:
    ldrb	r0, [r7, #1]
    sub	r0, #48
    cmp	r0, #22
    bhi	.L_case_4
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
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_7
.L_case_5:
    movs	r2, #10
    str	r2, [sp, #0]
    b	.L_skip_27
.L_case_6:
    movs	r3, #5
    str	r3, [sp, #0]
    b	.L_skip_27
.L_case_3:
    movs	r0, #3
    b	.L_skip_28
.L_case_2:
    movs	r1, #8
    str	r1, [sp, #0]
    b	.L_skip_27
.L_case_7:
    movs	r2, #7
    str	r2, [sp, #0]
    b	.L_skip_27
.L_case:
    movs	r3, #1
    str	r3, [sp, #0]
    b	.L_skip_27
.L_case_4:
    movs	r0, #15
.L_skip_28:
    str	r0, [sp, #0]
.L_skip_27:
    ldr	r1, =UnkRam_02028250
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r1, #10]
    and	r0, r2
    ldr	r3, [sp, #0]
    orr	r0, r3
    strb	r0, [r1, #10]
    b	.L_skip_29
    .ltorg
.L_skip_9:
    ldrb	r2, [r7, #0]
    lsl	r1, r2, #24
    cmp	r1, #0
    blt	.L_skip_30
    movs	r6, #6
    lsr	r0, r1, #24
    cmp	r0, #32
    bne	.L_skip_31
    mov	r3, sl
    cmp	r3, #0
    bne	.L_skip_31
    b	.L_skip_15
.L_skip_31:
    add	r0, r7, #0
    bl	F_080DE75C
    mul	r0, r6
    add	r0, r5, r0
    cmp	r0, #144
    ble	.L_skip_32
    movs	r5, #2
    movs	r0, #14
    add	r9, r0
    movs	r1, #0
    mov	sl, r1
    movs	r2, #1
    add	r8, r2
.L_skip_32:
    mov	r3, r8
    cmp	r3, #3
    bgt	.L_skip_33
    cmp	r3, #3
    bne	.L_skip_34
    mov	r0, sl
    cmp	r0, #23
    beq	.L_skip_33
.L_skip_34:
    ldrb	r0, [r7, #0]
    ldr	r3, =0x00002C0B
    add	r1, r5, #0
    mov	r2, r9
    bl	DrawAsciiGlyph
    ldrb	r0, [r7, #0]
    movs	r2, #192
    lsl	r2, r2, #4
    add	r1, r2, #0
    ldr	r3, [sp, #0]
    orr	r3, r1
    add	r1, r5, #0
    mov	r2, r9
    bl	DrawAsciiGlyph
    add	r5, r5, r6
    movs	r3, #1
    add	sl, r3
    add	r0, r5, r6
    cmp	r0, #143
    ble	.L_skip_15
    movs	r5, #2
    movs	r0, #14
    add	r9, r0
    movs	r1, #0
    mov	sl, r1
    add	r8, r3
    b	.L_skip_15
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_30:
    lsl	r4, r0, #8
    ldrb	r2, [r7, #1]
    orr	r4, r2
    ldrb	r3, [r7, #2]
    lsl	r1, r3, #8
    ldrb	r0, [r7, #3]
    orr	r1, r0
    movs	r6, #12
    add	r0, r5, #0
    add	r0, #24
    cmp	r0, #143
    ble	.L_skip_35
    add	r0, r1, #0
    bl	IsLineStartForbidden
    cmp	r0, #0
    bne	.L_skip_36
    add	r0, r4, #0
    bl	IsLineEndForbidden
    cmp	r0, #0
    beq	.L_skip_35
.L_skip_36:
    movs	r5, #2
    movs	r1, #14
    add	r9, r1
    movs	r2, #0
    mov	sl, r2
    movs	r3, #1
    add	r8, r3
.L_skip_35:
    add	r0, r5, r6
    cmp	r0, #143
    ble	.L_skip_37
    movs	r5, #2
    movs	r0, #14
    add	r9, r0
    movs	r1, #0
    mov	sl, r1
    movs	r2, #1
    add	r8, r2
.L_skip_37:
    mov	r3, r8
    cmp	r3, #3
    bgt	.L_skip_33
    cmp	r3, #3
    bne	.L_skip_38
    mov	r0, sl
    cmp	r0, #23
    bne	.L_skip_38
.L_skip_33:
    ldr	r2, =UnkRam_02028250
    movs	r0, #1
    ldrb	r1, [r2, #4]
    orr	r0, r1
    strb	r0, [r2, #4]
    movs	r0, #128
    ldrb	r3, [r2, #3]
    orr	r0, r3
    strb	r0, [r2, #3]
    str	r7, [r2, #12]
.L_skip_17:
    mov	r0, sl
    lsl	r1, r0, #24
    lsr	r1, r1, #24
    mov	r3, r8
    lsl	r0, r3, #24
    lsr	r0, r0, #16
    orr	r1, r0
    strh	r1, [r2, #6]
    b	.L_skip_39
    .ltorg
.L_skip_38:
    ldr	r3, =0x00002C0B
    add	r0, r4, #0
    add	r1, r5, #0
    mov	r2, r9
    bl	DrawSjisGlyph
    movs	r1, #192
    lsl	r1, r1, #4
    add	r0, r1, #0
    ldr	r3, [sp, #0]
    orr	r3, r0
    add	r0, r4, #0
    add	r1, r5, #0
    mov	r2, r9
    bl	DrawSjisGlyph
    add	r5, r5, r6
    movs	r2, #2
    add	sl, r2
    add	r0, r5, r6
    cmp	r0, #143
    ble	.L_skip_29
    movs	r5, #2
    movs	r3, #14
    add	r9, r3
    movs	r0, #0
    mov	sl, r0
    movs	r1, #1
    add	r8, r1
.L_skip_29:
    add	r7, #1
.L_skip_15:
    add	r7, #1
.L_skip:
    ldrb	r0, [r7, #0]
    cmp	r0, #0
    beq	.L_skip_40
    b	.L_loop
.L_skip_40:
    ldr	r2, =UnkRam_02028250
    str	r7, [r2, #12]
    mov	r3, sl
    lsl	r1, r3, #24
    lsr	r1, r1, #24
    mov	r3, r8
    lsl	r0, r3, #24
    lsr	r0, r0, #16
    orr	r1, r0
    strh	r1, [r2, #6]
    movs	r0, #128
    ldrb	r1, [r2, #3]
    orr	r0, r1
    movs	r1, #64
    orr	r0, r1
    strb	r0, [r2, #3]
.L_skip_39:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
