.file "_F_080D583C.S"
.thumb
F_080D583C:
    push	{r4, r5, lr}
    sub	sp, #4
    ldr	r1, =table_17F37EC
    ldr	r4, =ScreenWork
    ldrb	r2, [r4, #16]
    lsl	r0, r2, #28
    lsr	r0, r0, #26
    add	r0, r0, r1
    ldr	r5, [r0, #0]
    ldr	r0, =UnkRam_0202B510
    ldr	r1, =UnkRam_0202B540
    movs	r2, #176
    lsl	r2, r2, #2
    movs	r3, #2
    str	r3, [sp, #0]
    movs	r3, #15
    bl	InitTextBox
    ldr	r0, =0x000A0014
    movs	r1, #0
    add	r2, r5, #0
    bl	ShowTextBoxFitted
    movs	r0, #32
    ldrb	r1, [r4, #16]
    orr	r0, r1
    strb	r0, [r4, #16]
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r4, #17]
    and	r0, r2
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r4, #17]
    add	sp, #4
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
