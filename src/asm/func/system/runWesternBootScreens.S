.file "runWesternBootScreens.S"
.thumb
RunWesternBootScreens:
    push	{r4, r5, lr}
    ldr	r3, =SysState
    ldr	r1, =0x000001F3
    add	r0, r3, r1
    ldrb	r0, [r0, #0]
    lsr	r2, r0, #6
    movs	r0, #250
    lsl	r0, r0, #1
    add	r1, r3, r0
    movs	r0, #63
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #2
    orr	r0, r2
    add	r4, r3, #0
    cmp	r0, #5
    bls	.L_skip
    b	.L_skip_2
.L_skip:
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
    .word .L_case_2
    .word .L_case_3
.L_case:
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r0, #0
    strh	r0, [r1, #0]
    add	r1, #8
    movs	r0, #5
    strh	r0, [r1, #0]
    movs	r0, #160
    lsl	r0, r0, #19
    ldr	r1, =ui_system_debug_font_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    movs	r3, #192
    lsl	r3, r3, #19
    movs	r0, #32
    movs	r2, #128
    lsl	r2, r2, #3
.L_loop:
    add	r1, r0, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    strh	r1, [r3, #0]
    add	r3, #2
    sub	r2, #1
    cmp	r2, #0
    bne	.L_loop
    movs	r0, #32
    movs	r1, #20
    bl	InitTextCanvas
    ldr	r2, =TextState
    movs	r1, #1
    ldrb	r3, [r2, #8]
    orr	r1, r3
    movs	r0, #2
    orr	r1, r0
    strb	r1, [r2, #8]
    ldr	r3, =font_desc_glyphs
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
.L_loop_2:
    lsl	r1, r1, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #3
    add	r0, r0, r1
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    str	r0, [r2, #4]
    ldr	r5, =str_licensed_by_nintendo
    add	r0, r5, #0
    bl	GetAsciiTextWidth
    movs	r4, #240
    sub	r4, r4, r0
    lsr	r0, r4, #31
    add	r4, r4, r0
    asr	r4, r4, #1
    add	r0, r4, #1
    ldr	r2, =0x00000C0F
    movs	r1, #75
    add	r3, r5, #0
    bl	F_080E087C
    ldr	r2, =0x00000C08
    add	r0, r4, #0
    movs	r1, #74
    add	r3, r5, #0
    bl	F_080E087C
    ldr	r0, =VRAM + 0x4400
    movs	r1, #7
    bl	CopyTextToBg
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #1
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, =SysState
    ldr	r0, =0x000001F3
    add	r0, r0, r1
    mov	ip, r0
    ldrb	r5, [r0, #0]
    lsr	r0, r5, #6
    movs	r2, #250
    lsl	r2, r2, #1
    add	r4, r1, r2
    b	.L_skip_3
    .ltorg
.L_case_4:
    movs	r0, #2
    bl	FadeOutToWhite
    cmp	r0, #0
    bne	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    ldr	r0, =boot_screen_konami
    bl	ShowBitmapScreen
    ldr	r1, =REG_BG2CNT
    movs	r0, #1
    strh	r0, [r1, #0]
    sub	r1, #12
    ldr	r2, =0x00000404
    add	r0, r2, #0
    strh	r0, [r1, #0]
    ldr	r1, =SysState
    ldr	r3, =0x000001F3
    add	r3, r3, r1
    mov	ip, r3
    ldrb	r5, [r3, #0]
    lsr	r0, r5, #6
    movs	r2, #250
    lsl	r2, r2, #1
    add	r4, r1, r2
    b	.L_skip_3
    .ltorg
.L_case_2:
    movs	r0, #2
    bl	FadeInFromWhite
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r1, =SysState
    movs	r0, #250
    lsl	r0, r0, #1
    add	r4, r1, r0
    ldr	r0, =0xFFFFC03F
    ldrh	r2, [r4, #0]
    and	r0, r2
    strh	r0, [r4, #0]
    ldr	r3, =0x000001F3
    add	r3, r3, r1
    mov	ip, r3
    ldrb	r5, [r3, #0]
    lsr	r0, r5, #6
.L_skip_3:
    movs	r3, #63
    add	r1, r3, #0
    ldrb	r2, [r4, #0]
    and	r1, r2
    lsl	r1, r1, #2
    orr	r1, r0
    add	r1, #1
    movs	r2, #3
    and	r2, r1
    lsl	r2, r2, #6
    add	r0, r3, #0
    and	r0, r5
    orr	r0, r2
    mov	r2, ip
    strb	r0, [r2, #0]
    lsr	r1, r1, #2
    and	r1, r3
    movs	r0, #64
    neg	r0, r0
    ldrb	r3, [r4, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r4, #0]
    b	.L_skip_5
    .ltorg
.L_case_3:
    movs	r0, #250
    lsl	r0, r0, #1
    add	r5, r4, r0
    ldrh	r3, [r5, #0]
    lsl	r2, r3, #18
    lsr	r2, r2, #24
    add	r2, #1
    movs	r0, #255
    add	r1, r2, #0
    and	r1, r0
    lsl	r1, r1, #6
    ldr	r0, =0xFFFFC03F
    and	r0, r3
    orr	r0, r1
    strh	r0, [r5, #0]
    movs	r0, #255
    and	r2, r0
    cmp	r2, #120
    bne	.L_skip_5
    ldr	r1, =0x000001F3
    add	r1, r1, r4
    mov	ip, r1
    ldrb	r4, [r1, #0]
    lsr	r0, r4, #6
    movs	r3, #63
    add	r1, r3, #0
    ldrb	r2, [r5, #0]
    and	r1, r2
    lsl	r1, r1, #2
    orr	r1, r0
    add	r1, #1
    movs	r2, #3
    and	r2, r1
    lsl	r2, r2, #6
    add	r0, r3, #0
    and	r0, r4
    orr	r0, r2
    mov	r2, ip
    strb	r0, [r2, #0]
    lsr	r1, r1, #2
    and	r1, r3
    movs	r0, #64
    neg	r0, r0
    ldrb	r3, [r5, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r5, #0]
.L_skip_5:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #2
    bl	FadeOut
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
