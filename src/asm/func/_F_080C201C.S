.file "_F_080C201C.S"
.thumb
F_080C201C:
    push	{r4, r5, r6, lr}
    ldr	r4, =0xFFFFF000
    add	sp, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    lsl	r2, r2, #16
    lsr	r5, r2, #16
    bl	GetDuelistReply
    add	r4, r0, #0
    cmp	r4, #0
    bne	.L_skip
    ldr	r4, =empty_text_17D73F4
.L_skip:
    movs	r6, #128
    lsl	r6, r6, #4
    add	r6, sp
    add	r0, r6, #0
    add	r1, r4, #0
    add	r2, r5, #0
    movs	r3, #0
    bl	SimpleTextFormatProcessor
    mov	r0, sp
    add	r1, r4, #0
    add	r2, r5, #0
    movs	r3, #1
    bl	SimpleTextFormatProcessor
    ldr	r5, =TextState
    movs	r0, #2
    ldrb	r1, [r5, #8]
    orr	r0, r1
    strb	r0, [r5, #8]
    add	r4, r5, #0
    add	r4, #44
    movs	r0, #1
    ldrb	r1, [r4, #0]
    orr	r0, r1
    strb	r0, [r4, #0]
    movs	r0, #12
    movs	r1, #64
    movs	r2, #1
    movs	r3, #4
    bl	InitTextCanvasWrap
    ldr	r2, =0x00002008
    movs	r0, #1
    movs	r1, #1
    add	r3, r6, #0
    bl	DrawText
    movs	r0, #1
    movs	r1, #1
    movs	r2, #7
    mov	r3, sp
    bl	DrawText
    ldr	r0, =OBJ_VRAM + 0x4000
    movs	r1, #0
    movs	r2, #15
    bl	CopyCanvasRows
    movs	r0, #2
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
    ldr	r2, =PdaRecordScreen
    ldrh	r5, [r5, #14]
    lsl	r0, r5, #22
    lsr	r0, r0, #22
    add	r1, r0, #7
    asr	r0, r1, #3
    movs	r1, #0
    strh	r0, [r2, #6]
    strh	r1, [r2, #8]
    movs	r3, #128
    lsl	r3, r3, #5
    add	sp, r3
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
