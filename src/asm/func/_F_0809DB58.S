.file "_F_0809DB58.S"
.thumb
F_0809DB58:
    push	{r4, lr}
    sub	sp, #4
    add	r4, r0, #0
    movs	r3, #0
    cmp	r1, #12
    bne	.L_skip
    movs	r3, #2
.L_skip:
    ldr	r0, =UnkRam_03001980
    ldr	r1, =ScreenWork
    movs	r2, #1
    orr	r3, r2
    str	r3, [sp, #0]
    movs	r2, #90
    movs	r3, #8
    bl	InitTextBox
    movs	r0, #1
    movs	r1, #0
    bl	SetTextBoxBg
    ldr	r0, =0x00080018
    movs	r1, #0
    add	r2, r4, #0
    bl	ShowTextBoxFitted
    add	sp, #4
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
