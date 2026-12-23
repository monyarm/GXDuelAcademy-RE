.file "_F_080C2D40.S"
.thumb
F_080C2D40:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #8
    add	r4, r0, #0
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    ldr	r0, =table_17F322C
    lsl	r6, r4, #2
    add	r0, r6, r0
    ldrh	r7, [r0, #0]
    ldr	r5, =TextState
    movs	r0, #2
    ldrb	r1, [r5, #8]
    orr	r0, r1
    strb	r0, [r5, #8]
    add	r1, r5, #0
    add	r1, #44
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #11
    movs	r1, #13
    movs	r2, #1
    movs	r3, #2
    bl	InitTextCanvasWrap
    ldr	r0, =PdaRecordScreen
    ldrh	r0, [r0, #2]
    lsl	r0, r0, #21
    lsr	r0, r0, #24
    asr	r0, r4
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #3
    neg	r0, r0
    ldrb	r1, [r5, #8]
    and	r0, r1
    strb	r0, [r5, #8]
    ldr	r0, =char_bio_table
    add	r0, r6, r0
    ldr	r3, [r0, #0]
    movs	r0, #4
    movs	r1, #20
    movs	r2, #8
    bl	DrawText
    add	r0, r7, #0
    .ifdef REGION_JP
    bl	LoadDuelistFullName
    .else
    bl	LoadDuelistShortName
    .endif
    add	r3, r0, #0
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r3, =str_item
.L_skip_2:
    movs	r0, #8
    str	r0, [sp, #0]
    movs	r0, #7
    str	r0, [sp, #4]
    movs	r0, #0
    movs	r1, #44
    movs	r2, #2
    bl	DrawCenteredText
    ldr	r0, =VRAM + 0xA940
    movs	r1, #0
    bl	CopyTextToBg
    ldr	r1, =TextState
    add	r1, #44
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    bl	F_080C4BA4
    add	sp, #8
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
