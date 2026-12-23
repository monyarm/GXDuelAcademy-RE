.file "_F_080A8530.S"
.thumb
F_080A8530:
    push	{lr}
    sub	sp, #4
    ldr	r0, =UnkRam_0202B530
    ldr	r1, =UnkRam_0202B560
    movs	r2, #136
    lsl	r2, r2, #2
    movs	r3, #2
    str	r3, [sp, #0]
    movs	r3, #15
    bl	InitTextBox
    ldr	r0, =0x000A0014
    ldr	r2, =str_return_to_original_screen_without_changi
    movs	r1, #0
    bl	ShowTextBoxFitted
    ldr	r1, =ScreenWork
    movs	r0, #128
    ldrb	r2, [r1, #1]
    orr	r0, r2
    strb	r0, [r1, #1]
    add	sp, #4
    pop	{r0}
    bx	r0
    .ltorg
