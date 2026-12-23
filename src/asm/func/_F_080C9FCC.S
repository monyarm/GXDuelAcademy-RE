.file "_F_080C9FCC.S"
.thumb
F_080C9FCC:
    push	{r4, r5, r6, lr}
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6}
    add	r5, r0, #0
    add	r6, r1, #0
    mov	r9, r2
    mov	r8, r3
    ldr	r4, [sp, #24]
    lsl	r5, r5, #16
    lsr	r5, r5, #16
    lsl	r6, r6, #16
    lsr	r6, r6, #16
    mov	r0, r9
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r9, r0
    mov	r1, r8
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	r8, r1
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    movs	r0, #24
    movs	r1, #2
    bl	InitTextCanvas
    ldr	r2, =TextState
    movs	r1, #2
    ldrb	r0, [r2, #8]
    orr	r1, r0
    strb	r1, [r2, #8]
    ldr	r3, =font_desc_glyphs
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    lsl	r1, r1, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #3
    add	r0, r0, r1
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    str	r0, [r2, #4]
    movs	r0, #14
    movs	r1, #3
    movs	r2, #135
    add	r3, r5, #0
    bl	F_080E08DC
    movs	r0, #47
    movs	r1, #3
    movs	r2, #135
    add	r3, r6, #0
    bl	F_080E08DC
    ldr	r0, =UnkRam_02019DB0
    lsl	r4, r4, #3
    add	r4, r4, r0
    ldrh	r0, [r4, #8]
    bl	LoadDuelistFullName
    add	r3, r0, #0
    movs	r0, #66
    movs	r1, #2
    movs	r2, #135
    bl	DrawText
    mov	r1, r8
    lsl	r0, r1, #5
    movs	r1, #192
    lsl	r1, r1, #19
    add	r0, r0, r1
    movs	r1, #0
    bl	CopyTextToBg
    movs	r1, #134
    lsl	r1, r1, #2
    ldr	r2, =VRAM + 0xB006
    mov	r0, r9
    mov	r3, r8
    bl	F_080C9D34
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
