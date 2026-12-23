.file "replaceNumberInTemplate.S"
.thumb
ReplaceNumberInTemplate:
    push	{r4, r5, lr}
    add	r5, r0, #0
    add	r4, r1, #0
    b	.L_skip
.L_loop:
    cmp	r0, #37
    bne	.L_skip_2
    ldrb	r0, [r4, #1]
    cmp	r0, #100
    bne	.L_skip_2
    movs	r0, #0
    strb	r0, [r5, #0]
    add	r4, #2
.ifdef REGION_JP
    ldr	r1, =SaveData
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
.else
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
.endif
    bne	.L_skip_3
    add	r0, r5, #0
    add	r1, r2, #0
    bl	AppendFullWidthNumber
    b	.L_skip_4
    .ltorg
.L_skip_3:
    add	r0, r5, #0
    add	r1, r2, #0
    bl	StringConcatenateWithInt
.L_skip_4:
    add	r0, r5, #0
    add	r1, r4, #0
    bl	StrCat
    b	.L_return
.L_skip_2:
    ldrb	r0, [r4, #0]
    strb	r0, [r5, #0]
    add	r4, #1
    add	r5, #1
.L_skip:
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    bne	.L_loop
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
