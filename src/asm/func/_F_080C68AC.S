.file "_F_080C68AC.S"
.thumb
F_080C68AC:
    push	{r4, r5, r6, lr}
    mov	r6, r8
    push	{r6}
    sub	sp, #8
    ldr	r4, =TextState
    movs	r0, #3
    neg	r0, r0
    ldrb	r1, [r4, #8]
    and	r0, r1
    strb	r0, [r4, #8]
    add	r4, #44
    movs	r0, #1
    ldrb	r1, [r4, #0]
    orr	r0, r1
    strb	r0, [r4, #0]
    movs	r0, #11
    movs	r1, #13
    movs	r2, #1
    movs	r3, #2
    bl	InitTextCanvasWrap
    ldr	r5, =str_result_record
    movs	r0, #8
    mov	r8, r0
    str	r0, [sp, #0]
    movs	r6, #7
    str	r6, [sp, #4]
    movs	r0, #0
    movs	r1, #44
    movs	r2, #2
    add	r3, r5, #0
    bl	DrawCenteredText
.ifdef REGION_JP
    ldr	r1, =0xFFFFF3D8
.else
    ldr	r1, =0xFFFFF538
.endif
    add	r3, r5, r1
    mov	r0, r8
    str	r0, [sp, #0]
    str	r6, [sp, #4]
    movs	r0, #0
    movs	r1, #44
    movs	r2, #56
    bl	DrawCenteredText
.ifdef REGION_JP
    ldr	r1, =0xFFFFFD10
.else
    ldr	r1, =0xFFFFFD2A
.endif
    add	r5, r5, r1
    mov	r0, r8
    str	r0, [sp, #0]
    str	r6, [sp, #4]
    movs	r0, #0
    movs	r1, #44
    movs	r2, #82
    add	r3, r5, #0
.L_loop:
    bl	DrawCenteredText
    ldr	r0, =VRAM + 0xA940
    movs	r1, #0
    bl	CopyTextToBg
    movs	r0, #2
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
    bl	F_080C4BA4
    add	sp, #8
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
