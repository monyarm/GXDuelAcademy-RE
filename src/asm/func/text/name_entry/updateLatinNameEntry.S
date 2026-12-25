.file "updateLatinNameEntry.S"
.thumb
UpdateLatinNameEntry:
    push	{r4, r5, r6, lr}
    bl	DrawLatinNameEntrySprites
    ldr	r4, =ScreenWork
    movs	r0, #128
    ldrb	r1, [r4, #1]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r6, r0, #24
    cmp	r6, #0
    beq	.L_skip
    movs	r0, #0
    bl	RunTextBox
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #127
    ldrb	r1, [r4, #1]
    and	r0, r1
    strb	r0, [r4, #1]
    movs	r0, #2
    ldrb	r4, [r4, #0]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    ldr	r0, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r5, r0, r1
    movs	r0, #8
    ldrh	r1, [r5, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    movs	r0, #13
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    movs	r1, #8
    orr	r0, r1
    strb	r0, [r4, #0]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r4, #2]
    and	r0, r1
    movs	r1, #3
    orr	r0, r1
    strb	r0, [r4, #2]
    add	r0, r4, #0
    add	r0, #44
    movs	r1, #3
    movs	r2, #0
    bl	ObjAnimeSetAnim
    movs	r0, #1
    bl	PlaySfx
.L_skip_3:
    movs	r0, #2
    ldrh	r5, [r5, #0]
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_4
    ldrb	r3, [r4, #2]
    movs	r0, #240
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_5
    ldrb	r1, [r4, #0]
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_6
    movs	r0, #3
    bl	PlaySfx
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    movs	r0, #2
    orr	r0, r1
    strb	r0, [r4, #0]
    bl	ShowReturnUnchangedBox
    movs	r0, #2
    bl	PlaySfx
    b	.L_skip_4
.L_skip_5:
    lsl	r1, r3, #24
    lsr	r1, r1, #28
    sub	r1, #1
    lsl	r2, r1, #4
    movs	r0, #15
    and	r0, r3
    orr	r0, r2
    strb	r0, [r4, #2]
    movs	r0, #15
    and	r1, r0
    add	r0, r4, #4
    add	r1, r1, r0
    strb	r6, [r1, #0]
    bl	DrawEnteredName
    movs	r0, #2
    bl	PlaySfx
.L_skip_2:
    movs	r0, #0
    b	.L_return
.L_skip_4:
    ldr	r1, =ScreenWork
    movs	r0, #12
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_7
    bl	F_080A99A8
    b	.L_skip_8
    .ltorg
.L_skip_7:
    bl	F_080A985C
.L_skip_8:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
