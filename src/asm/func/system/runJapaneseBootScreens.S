.file "runJapaneseBootScreens.S"
.thumb
RunJapaneseBootScreens:
    push	{r4, r5, r6, lr}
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
    .word .L_case_5
.L_case:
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
    ldr	r0, =0x000001F3
    add	r6, r1, r0
    ldrb	r5, [r6, #0]
    lsr	r0, r5, #6
    movs	r2, #250
    lsl	r2, r2, #1
    add	r4, r1, r2
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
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
    beq	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    ldr	r1, =0x000001F3
    add	r6, r4, r1
    ldrb	r4, [r6, #0]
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
    strb	r0, [r6, #0]
    lsr	r1, r1, #2
    and	r1, r3
    movs	r0, #64
    neg	r0, r0
    ldrb	r2, [r5, #0]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r5, #0]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    movs	r0, #2
    bl	FadeOutToWhite
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r0, =boot_screen_jp
    bl	ShowBitmapScreen
    ldr	r1, =SysState
    ldr	r0, =0x000001F3
    add	r6, r1, r0
    ldrb	r5, [r6, #0]
    lsr	r0, r5, #6
    movs	r2, #250
    lsl	r2, r2, #1
    add	r4, r1, r2
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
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
    ldr	r0, =0x000001F3
    add	r6, r1, r0
    ldrb	r5, [r6, #0]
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
    strb	r0, [r6, #0]
    lsr	r1, r1, #2
    and	r1, r3
    movs	r0, #64
    neg	r0, r0
    ldrb	r2, [r4, #0]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #0]
    b	.L_skip_5
    .ltorg
.L_case_5:
    add	r5, r4, #0
    movs	r0, #250
    lsl	r0, r0, #1
    add	r6, r5, r0
    ldrh	r3, [r6, #0]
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
    strh	r0, [r6, #0]
    movs	r0, #255
    and	r2, r0
    cmp	r2, #120
    beq	.L_skip_6
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r5, r2
    movs	r0, #11
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
.L_skip_6:
    ldr	r0, =0x000001F3
    add	r5, r4, r0
    ldrb	r4, [r5, #0]
    lsr	r0, r4, #6
    movs	r3, #63
    add	r1, r3, #0
    ldrb	r2, [r6, #0]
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
    strb	r0, [r5, #0]
    lsr	r1, r1, #2
    and	r1, r3
    movs	r0, #64
    neg	r0, r0
    ldrb	r2, [r6, #0]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r6, #0]
.L_skip_5:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_2:
    movs	r0, #2
    bl	FadeOut
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
