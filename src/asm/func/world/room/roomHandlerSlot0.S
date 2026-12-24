.file "roomHandlerSlot0.S"
.thumb
RoomHandlerSlot0:
    push	{r4, r5, r6, lr}
    ldr	r5, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r5, r1
    ldr	r6, [r0, #0]
    movs	r2, #186
    lsl	r2, r2, #1
    add	r0, r5, r2
    movs	r1, #0
    movs	r4, #1
    strh	r4, [r0, #0]
    movs	r0, #128
    lsl	r0, r0, #19
    strh	r1, [r0, #0]
    bl	ResetBgAffine
    bl	BgResetOffsets
    bl	FadeScreenToBlack
    bl	InitExamDisplay
    ldr	r1, =0x00000544
    add	r0, r6, r1
    ldrb	r0, [r0, #0]
    and	r4, r0
    cmp	r4, #0
    beq	.L_skip
    movs	r2, #242
    lsl	r2, r2, #1
    add	r0, r5, r2
    ldr	r1, [r0, #0]
    str	r1, [r6, #4]
    ldr	r1, =ExamVBlank+1
    str	r1, [r0, #0]
.L_skip:
    ldr	r0, =0x00000545
    add	r1, r6, r0
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #1
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
